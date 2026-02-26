From: "qweered" <qweered@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hooky: init at 1.0.3
Date: Thu, 26 Feb 2026 03:29:40 +0000
Message-ID: <493902.rc2856689574@nixpkgs.nixlore.dev>
In-Reply-To: <493902.rc2855958370@nixpkgs.nixlore.dev>
References: <493902@nixpkgs.nixlore.dev> <493902.rc2855958370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493902#discussion_r2856689574
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/hooky/package.nix b/pkgs/by-name/ho/hooky/package.nix
> @@ -0,0 +1,67 @@
> [...]
> +  ];
> +  doCheck = false;
> +
> +  homepage = "https://github.com/brandonchinn178/hooky";
> +  description = "A minimal git hooks manager.";
> +  maintainers = with lib.maintainers; [ brandonchinn178 ];
> +  license = lib.licenses.bsd3;
> +  mainProgram = "hooky";

Yeah it seams like haskell.mkDerivation does not support meta, lets revert to old state then
