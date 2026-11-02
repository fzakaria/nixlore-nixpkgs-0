From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-manipulator: init at 0.2.0
Date: Mon, 02 Nov 2026 14:15:55 +0000
Message-ID: <580817.rc4443428671@nixpkgs.nixlore.dev>
In-Reply-To: <580817.rc4443302038@nixpkgs.nixlore.dev>
References: <580817@nixpkgs.nixlore.dev> <580817.rc4443302038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580817#discussion_r4443428671
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -999,6 +999,8 @@ with pkgs;
>  
>    mkosi-full = mkosi.override { withQemu = true; };
>  
> +  nix-manipulator = with python3Packages; toPythonApplication nix-manipulator;
> +

Please see https://github.com/NixOS/nixpkgs/issues/537188, I think for now it should stay in all-packages.nix
