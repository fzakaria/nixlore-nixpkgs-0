From: "Vonfry" <Vonfry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacsPackages.ghostel: 0.39.0-unstable-2026-06-26 -> 0.41.0-unstable-2026-07-05
Date: Sun, 05 Jul 2026 16:53:26 +0000
Message-ID: <538633.rc3525259799@nixpkgs.nixlore.dev>
In-Reply-To: <538633.rc3524998053@nixpkgs.nixlore.dev>
References: <538633@nixpkgs.nixlore.dev> <538633.rc3524998053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538633#discussion_r3525259799
X-GitHub-Login: Vonfry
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

Yeah, `installArtifact` was removed. IMO, it is fine because this package isn't a generic library, but only for emacs packages. Therefore, a custom install file hierarchy looks good.
