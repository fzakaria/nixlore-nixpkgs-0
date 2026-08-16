From: "TheRealGramdalf" <TheRealGramdalf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] {nixos, nixos/tests}/traefik: re-refactor traefik, update tests
Date: Sun, 16 Aug 2026 19:54:58 +0000
Message-ID: <490985.rc3792687250@nixpkgs.nixlore.dev>
In-Reply-To: <490985.patch.d196bcba3432@nixpkgs.nixlore.dev>
References: <490985@nixpkgs.nixlore.dev> <490985.patch.d196bcba3432@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490985#discussion_r3792687250
X-GitHub-Login: TheRealGramdalf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ge/geoblock/package.nix b/pkgs/by-name/ge/geoblock/package.nix
> @@ -0,0 +1,20 @@
> [...]
> +  owner = "PascalMinder";
> +  version = "0.3.3";
> +  hash = "sha256-gLhihjsBJEKGzpIwWzu/zmvLJbqnqXsF8ZiJWWKwDIA=";
> +
> +  meta = {
> +    description = "Traefik plugin that denies requests based on country of origin";
> +    homepage = "https://plugins.traefik.io/plugins/62d6ce04832ba9805374d62c/geo-block";
> +    license = lib.licenses.asl20;

```suggestion
    license = [ lib.licenses.asl20 ];
```
