From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] pkgs/desktops/xfce: move panel plugins to top-level
Date: Thu, 25 Dec 2025 15:32:45 +0000
Message-ID: <472595.rc2647122333@nixpkgs.nixlore.dev>
In-Reply-To: <472595.patch.d38508bc5b1f@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev> <472595.patch.d38508bc5b1f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595#discussion_r2647122333
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix b/pkgs/by-name/xf/xfce4-dockbarx-plugin/package.nix
> @@ -25,6 +25,8 @@ stdenv.mkDerivation rec {
>      sha256 = "sha256-ZxaWORqA8LiM4CzakxClg5C6AsyHrzCGydgboCrC45g=";
>    };
>  
> +  cmakeFlags = [ (lib.cmakeFeature "CMAKE_POLICY_VERSION_MINIMUM" "3.5") ];

#445447 suggests bumping straight to 3.10, but I think upstream already has a [new release](https://github.com/xuzhen/xfce4-dockbarx-plugin/releases/tag/v0.7.3) for this so I will also update it here  (I doubt if anyone is using this package though...)
