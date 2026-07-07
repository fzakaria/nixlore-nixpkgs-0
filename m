From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bambu-studio: 02.05.00.67 -> 02.08.00.50
Date: Tue, 07 Jul 2026 12:00:25 +0000
Message-ID: <518218.rc3536223512@nixpkgs.nixlore.dev>
In-Reply-To: <518218.patch.64ae8ff6da7b@nixpkgs.nixlore.dev>
References: <518218@nixpkgs.nixlore.dev> <518218.patch.64ae8ff6da7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518218#discussion_r3536223512
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ba/bambu-studio/package.nix b/pkgs/by-name/ba/bambu-studio/package.nix
> @@ -215,6 +219,17 @@ stdenv.mkDerivation (finalAttrs: {
>      mv $out/README.md $out/share/BambuStudio/README.md
>    '';
>  
> +  postPatch = ''

`postPatch` should be moved right below `patches = `.
