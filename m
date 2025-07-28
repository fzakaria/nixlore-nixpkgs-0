From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] anarch-re: init at z2
Date: Mon, 28 Jul 2025 21:04:59 +0000
Message-ID: <429114.rc2237863649@nixpkgs.nixlore.dev>
In-Reply-To: <429114.rc2237847410@nixpkgs.nixlore.dev>
References: <429114@nixpkgs.nixlore.dev> <429114.rc2237847410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429114#discussion_r2237863649
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anarch-re/package.nix b/pkgs/by-name/an/anarch-re/package.nix
> @@ -0,0 +1,58 @@
> [...]
> +  strictDeps = true;
> +
> +  depsBuildBuild = [ buildPackages.stdenv.cc ];
> +
> +  nativeBuildInputs = [
> +    pkg-config
> +    copyDesktopItems
> +  ];

Version check hook specifically should go in `nativeInstallCheckInputs`
