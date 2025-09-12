From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] maintainers: add `mikatammi` AND add mikatammi as a maintainer to botan-bindings and botan-low
Date: Fri, 12 Sep 2025 15:16:26 +0000
Message-ID: <442357.rc2344576551@nixpkgs.nixlore.dev>
In-Reply-To: <442357.patch.717ac3b883c8@nixpkgs.nixlore.dev>
References: <442357@nixpkgs.nixlore.dev> <442357.patch.717ac3b883c8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442357#discussion_r2344576551
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/main.yaml
> @@ -188,6 +188,10 @@ package-maintainers:
>      - nvfetcher
>      - arch-web
>      - uusi
> +  botan-bindings:
> +    - mikatammi
> +  botan-low:
> +    - mikatammi

These are the wrong way around, that's why the script didn't do anything :)

```
mikatammi:
- botan-bindings
- botan-low
```

etc.
