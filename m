From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.39.0-unstable-2026-06-26 -> 0.41.0-unstable-2026-07-05
Date: Sun, 05 Jul 2026 13:43:53 +0000
Message-ID: <538633.rc3524998053@nixpkgs.nixlore.dev>
In-Reply-To: <538633.patch.0d0f425671a7@nixpkgs.nixlore.dev>
References: <538633@nixpkgs.nixlore.dev> <538633.patch.0d0f425671a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538633#discussion_r3524998053
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/ghostel/package.nix
> @@ -77,7 +64,7 @@ melpaBuild {
>    '';
>  
>    preBuild = ''
> -    install ${module}/lib/libghostel-module${libExt} ghostel-module${libExt}
> +    install ${module}/ghostel-module${libExt} ghostel-module${libExt}

It is interesting that the seemingly standard install step was removed.  As a result, a lib is not installed to the standard place `lib/`.
