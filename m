From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various: gnome-circle 2026-08-29 updates
Date: Sun, 30 Aug 2026 18:57:04 +0000
Message-ID: <557740.rc3890243591@nixpkgs.nixlore.dev>
In-Reply-To: <557740.rc3887838047@nixpkgs.nixlore.dev>
References: <557740@nixpkgs.nixlore.dev> <557740.rc3887838047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557740#discussion_r3890243591
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ke/keypunch/package.nix b/pkgs/by-name/ke/keypunch/package.nix
> @@ -54,6 +54,8 @@ stdenv.mkDerivation (finalAttrs: {
>  
>    buildInputs = [ libadwaita ];
>  
> +  mesonBuildType = "release";

> Doesn't seem like broken to me:

Broken refers to the development assets being used, not the package not building in this case.

## Before
https://github.com/user-attachments/assets/db47de06-5a18-4826-9962-a265ad4786b0

## After
https://github.com/user-attachments/assets/a68b7d90-ec23-4bf6-8c3c-523f0557f0c1
