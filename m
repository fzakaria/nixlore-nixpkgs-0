From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] apophenia: init at 1.0
Date: Sat, 06 Sep 2025 10:45:04 +0000
Message-ID: <440621.rc2326892816@nixpkgs.nixlore.dev>
In-Reply-To: <440621.patch.f4507eba8102@nixpkgs.nixlore.dev>
References: <440621@nixpkgs.nixlore.dev> <440621.patch.f4507eba8102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440621#discussion_r2326892816
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -7287,6 +7287,8 @@ with pkgs;
>  
>    ansi2html = with python3.pkgs; toPythonApplication ansi2html;
>  
> +  apophenia = callPackage ../development/libraries/apophenia { };

don't make paths up, this is not where the package file is located. also, `pkgs` gets automatically populated by `pkgs/by-name` contents, so no need to edit `all-packages.nix` **at all**
