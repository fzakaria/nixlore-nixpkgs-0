From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] neowall: init at 0.4.2
Date: Sat, 06 Dec 2025 21:40:36 +0000
Message-ID: <468526.rc2595546204@nixpkgs.nixlore.dev>
In-Reply-To: <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
References: <468526@nixpkgs.nixlore.dev> <468526.patch.c7d0ac1d83e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468526#discussion_r2595546204
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ne/neowall/package.nix b/pkgs/by-name/ne/neowall/package.nix
> @@ -0,0 +1,68 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "1ay1";
> +    repo = "neowall";
> +    tag = "v${finallAttrs.version}";
> +    hash = "sha256-q/M79ol4l4YIsewP50/6I2C5zKmF1Bc4mgIC896qxPY=";
> +  };
> +
> +  PKG_CONFIG_PATH = lib.strings.makeSearchPath "lib/pkgconfig" [

```suggestion
  env.PKG_CONFIG_PATH = lib.strings.makeSearchPath "lib/pkgconfig" [
```
