From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.mutagen: 1.47.0 -> 1.48.1
Date: Mon, 10 Aug 2026 15:01:01 +0000
Message-ID: <550845.rc3750691733@nixpkgs.nixlore.dev>
In-Reply-To: <550845.patch.0b2788231866@nixpkgs.nixlore.dev>
References: <550845@nixpkgs.nixlore.dev> <550845.patch.0b2788231866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550845#discussion_r3750691733
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mutagen/default.nix b/pkgs/development/python-modules/mutagen/default.nix
> @@ -17,31 +16,24 @@
> [...]
>      "doc"
>    ];
>  
> -  nativeBuildInputs = [
> +  build-system = [
>      setuptools
>      sphinx
>      sphinx-rtd-theme

Those two should go back to nativeBuildInputs and we should replace postInstall with sphinxHook. see https://github.com/NixOS/nixpkgs/pull/547702/commits/b174a8b48d7c2335b8dbc5b547c1558d2ba089d0
