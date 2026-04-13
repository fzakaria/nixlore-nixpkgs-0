From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feedbackd: 0.8.5 -> 0.8.9
Date: Mon, 13 Apr 2026 13:19:53 +0000
Message-ID: <505842.rc3073246927@nixpkgs.nixlore.dev>
In-Reply-To: <505842.patch.0790cda9c44d@nixpkgs.nixlore.dev>
References: <505842@nixpkgs.nixlore.dev> <505842.patch.0790cda9c44d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505842#discussion_r3073246927
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fe/feedbackd/package.nix b/pkgs/by-name/fe/feedbackd/package.nix
> @@ -103,6 +107,10 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>  
>    passthru = {
> +    tests.pkg-config = testers.hasPkgConfigModules {
> +      package = finalAttrs.finalPackage;
> +      versionCheck = true;
> +    };
>      updateScript = nix-update-script { };
>    };

Please update the homepage to https://gitlab.freedesktop.org/feedbackd/feedbackd
