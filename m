From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.nix-manipulator: init at 0.2.0
Date: Wed, 04 Nov 2026 11:57:49 +0000
Message-ID: <580817.rc4467130441@nixpkgs.nixlore.dev>
In-Reply-To: <580817.rc4443302038@nixpkgs.nixlore.dev>
References: <580817@nixpkgs.nixlore.dev> <580817.rc4443302038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580817#discussion_r4467130441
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

I've moved it to by-name. Maybe it makes sense to keep overridable packages in top-level all-packages.nix.
