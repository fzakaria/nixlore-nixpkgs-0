From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portless: init at 0.15.5
Date: Fri, 25 Sep 2026 13:13:58 +0000
Message-ID: <555014.rc4104835508@nixpkgs.nixlore.dev>
In-Reply-To: <555014.rc3941290186@nixpkgs.nixlore.dev>
References: <555014@nixpkgs.nixlore.dev> <555014.rc3941290186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555014#discussion_r4104835508
X-GitHub-Login: GuillaumeDesforges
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

✅ The package now fetches tag `v0.15.5` from GitHub and builds from source with pnpm and Node.js 24.
