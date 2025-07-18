From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mphidflash: init at version 1.8
Date: Fri, 18 Jul 2025 00:01:23 +0000
Message-ID: <426213.rc2214530360@nixpkgs.nixlore.dev>
In-Reply-To: <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
References: <426213@nixpkgs.nixlore.dev> <426213.patch.f8a133b21b2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426213#discussion_r2214530360
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mp/mphidflash/package.nix b/pkgs/by-name/mp/mphidflash/package.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sha256 = "sha256-akQjkkbGxkurBifTZuI+iVs8O2i8MM0LgMUYztg5hzE=";
> +  };
> +
> +  nativeBuildInputs = [ libusb-compat-0_1 ];
> +
> +  buildPhase = ''
> +    make mphidflash64
> +  '';

this may not be necessary. If it is, add runHook {pre,post}Build
