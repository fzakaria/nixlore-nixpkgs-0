From: "zimward" <zimward@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ltspice: init at 24.1.10
Date: Sat, 25 Oct 2025 09:18:00 +0000
Message-ID: <453532.rc2462684657@nixpkgs.nixlore.dev>
In-Reply-To: <453532.rc2462680627@nixpkgs.nixlore.dev>
References: <453532@nixpkgs.nixlore.dev> <453532.rc2462680627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453532#discussion_r2462684657
X-GitHub-Login: zimward
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/lt/ltspice/package.nix b/pkgs/by-name/lt/ltspice/package.nix
> @@ -0,0 +1,94 @@
> [...]
> +    msitools
> +    icoutils
> +    imagemagick
> +    copyDesktopItems
> +  ];
> +
> +  wine = lib.getExe wine64;
> +  __structuredAttrs = true;

mostly because i somehow forgot i can just do a nix string interpolation directly
