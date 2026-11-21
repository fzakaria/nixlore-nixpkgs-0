From: "trespaul" <trespaul@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: Rephrase doc-comment of 'legacyPackages'
Date: Sat, 21 Nov 2026 13:14:58 +0000
Message-ID: <565820.rc4652630804@nixpkgs.nixlore.dev>
In-Reply-To: <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
References: <565820@nixpkgs.nixlore.dev> <565820.patch.dc2eef0b0d34@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565820#discussion_r4652630804
X-GitHub-Login: trespaul
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/flake.nix b/flake.nix
> @@ -205,21 +205,33 @@
> [...]
> +           the flakes `output.packages` attribute. The children of the
> +           `outputs.packages` flake attribute must follow the schema of
> +           `packages.<system>.<name>`. The `<name>` portion allows no further
> +           nesting, so tree structures would require flattening. The
> +           `outputs.legacyPackages` attribute imposes no such restrictions. See
> +           also <https://github.com/NixOS/nix/commit/3488fa7c6cef487d3f9501e89894f9e632e678db>.
> +        2. In addition, the tree structure of nixpkgs slows down evaluation.
> +           That is because for each attribute in the tree, it is necessary to

```suggestion
           This is because for each attribute in the tree, it is necessary to
```
