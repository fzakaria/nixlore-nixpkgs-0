From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Wed, 14 Oct 2026 12:00:25 +0000
Message-ID: <565820.rc4270458313@nixpkgs.nixlore.dev>
In-Reply-To: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4270458313
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -207,14 +207,27 @@
> [...]
> +           `rustPackages.cargo`. However, the children of the
> +           `outputs.packages` flake attribute must follow the schema of
> +           `packages.<system>.<name>`. The `<name>` portion allows no further
> +           nesting, so tree structures would require flattening. See also
> +           <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>
> +
> +        Even if stalling the CLI output during `nix flake show nixpkgs` were
> +        acceptable, evaluating the nested `legacyPackages` is slow.

"Even if [being slow is acceptable], evaluating `legacyPackages` is slow." But if being slow is acceptable, then `legacyPackages` being slow would also be acceptable, so this does not follow.
