From: "faukah" <faukah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fleet-{orbit,desktop}: 1.55.0 -> 1.63.0
Date: Sat, 28 Nov 2026 13:54:38 +0000
Message-ID: <556865.rc4727280319@nixpkgs.nixlore.dev>
In-Reply-To: <556865.patch.3083fd136ac5@nixpkgs.nixlore.dev>
References: <556865@nixpkgs.nixlore.dev> <556865.patch.3083fd136ac5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556865#discussion_r4727280319
X-GitHub-Login: faukah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/fleet-desktop/package.nix b/pkgs/by-name/fl/fleet-desktop/package.nix
> @@ -43,6 +39,9 @@ buildGoModule {
>  
>    doInstallCheck = true;
>    nativeInstallCheckInputs = [ versionCheckHook ];
> +  postInstallCheck = ''
> +    test ! -e "$out/bin/.fleet-desktop-wrapped"
> +  '';

what is this for?
