From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] kdePackages: Gear 25.08 -> 25.12
Date: Thu, 11 Dec 2025 14:26:05 +0000
Message-ID: <464987.rc2610794619@nixpkgs.nixlore.dev>
In-Reply-To: <464987.patch.d716428a179e@nixpkgs.nixlore.dev>
References: <464987@nixpkgs.nixlore.dev> <464987.patch.d716428a179e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464987#discussion_r2610794619
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/kquickimageedit/default.nix b/pkgs/development/libraries/kquickimageedit/default.nix
> @@ -6,25 +6,34 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ extra-cmake-modules ];
>    buildInputs = [
>      kdePackages.kirigami
>      qtbase
>      qtdeclarative
> +    (opencv.override {

Basically the same as spectacle https://github.com/NixOS/nixpkgs/blob/master/pkgs/kde/plasma/spectacle/default.nix
