From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tests/forgejo: remove gitea-actions-runner compatibility test
Date: Fri, 16 Oct 2026 12:24:26 +0000
Message-ID: <574596.rc4294612146@nixpkgs.nixlore.dev>
In-Reply-To: <574596.patch.0fe8f06799e8@nixpkgs.nixlore.dev>
References: <574596@nixpkgs.nixlore.dev> <574596.patch.0fe8f06799e8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574596#discussion_r4294612146
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/release-notes/rl-2611.section.md b/doc/release-notes/rl-2611.section.md
> @@ -123,6 +123,8 @@
>  
>  - `landrun` was updated to `0.1.17`, which included breaking changes, reference the [breaking changes](https://github.com/Zouuup/landrun/releases/tag/v0.1.17) section in the `landrun` release notes.
>  
> +- `services.gitea-actions-runner` is no longer compatible with the `pkgs.forgejo-runner` executable, migrate to `services.forgejo-runner`.

Those are the release notes for nixpkgs, not NixOS. This belongs in [`nixos/doc/manual/release-notes/rl-2611.section.md`](https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes/rl-2611.section.md)
