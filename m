From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] emacsPackages.cask: 0.9.0 -> 0.9.1
Date: Tue, 30 Sep 2025 02:29:58 +0000
Message-ID: <445674.rc2389688985@nixpkgs.nixlore.dev>
In-Reply-To: <445674.rc2387173901@nixpkgs.nixlore.dev>
References: <445674@nixpkgs.nixlore.dev> <445674.rc2387173901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445674#discussion_r2389688985
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix b/pkgs/applications/editors/emacs/elisp-packages/manual-packages/cask/package.nix
> @@ -4,68 +4,101 @@
> [...]
> +    nixpkg-dependencies = getAllDependenciesOfPkg finalAttrs.finalPackage;
> +    load-path-mod = builtins.concatStringsSep " " (map formatLoadPath nixpkg-dependencies);
> +    native-load-path-mod = builtins.concatStringsSep " " (map formatNativeLoadPath nixpkg-dependencies);
> +    emacs-builtin-deps = [
> +      "cl-lib"
> +      "eieio"
> +    ];
> +    deps-mod = builtins.concatStringsSep " " (

Noted. I have updated the casing to camel case. I have updated the variable names to align with your recommendations.
