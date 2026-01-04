From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] emacsPackages.elpaca: 0-unstable-2025-02-16 -> 0-unstable-2025-11-06
Date: Sun, 04 Jan 2026 12:56:51 +0000
Message-ID: <470901.rc2659646514@nixpkgs.nixlore.dev>
In-Reply-To: <470901.patch.515ed78687e9@nixpkgs.nixlore.dev>
References: <470901@nixpkgs.nixlore.dev> <470901.patch.515ed78687e9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470901#discussion_r2659646514
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/elpaca/default.nix
> @@ -6,25 +6,67 @@
>    lib,
>  }:
>  
> -melpaBuild {
> +melpaBuild rec {

No need to use `rec` after you start to use the shell variable `melpaVersion`.

Or you can use the nix variable `finalAttrs.melpaVersion`.
