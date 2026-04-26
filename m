From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psi-plus: migrate to qt6, drop 'webkit' chat backend
Date: Sun, 26 Apr 2026 16:51:44 +0000
Message-ID: <513724.rc3143815024@nixpkgs.nixlore.dev>
In-Reply-To: <513724.patch.35904c4c42c9@nixpkgs.nixlore.dev>
References: <513724@nixpkgs.nixlore.dev> <513724.patch.35904c4c42c9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513724#discussion_r3143815024
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -10135,7 +10144,7 @@ with pkgs;
>  
>    psi = libsForQt5.callPackage ../applications/networking/instant-messengers/psi { };
>  
> -  psi-plus = libsForQt5.callPackage ../applications/networking/instant-messengers/psi-plus { };
> +  psi-plus = qt6Packages.callPackage ../applications/networking/instant-messengers/psi-plus { };

huh? is this a thing we do? I thought qt6 stuff just goes in by-name
