From: "Videl" <Videl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portless: init at 0.15.5
Date: Sat, 05 Sep 2026 16:42:56 +0000
Message-ID: <555014.rc3941290186@nixpkgs.nixlore.dev>
In-Reply-To: <555014.patch.0ed39621781a@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev> <555014.patch.0ed39621781a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014#discussion_r3941290186
X-GitHub-Login: Videl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/portless/package.nix b/pkgs/by-name/po/portless/package.nix
> @@ -0,0 +1,48 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://registry.npmjs.org/portless/-/portless-${finalAttrs.version}.tgz";
> +    hash = "sha256-92+3+NOQ1uCDaiXg+VShBmVCjqzUxy83CMqix7UEPS4=";
> +  };
> +
> +  # npm tarballs extract under a "package/" subdirectory
> +  sourceRoot = "package";

I'd use the GitHub link get rid of the extra sourceRoot instruction, and making the build with Nix.
