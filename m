From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Sat, 02 Aug 2025 08:46:59 +0000
Message-ID: <430235.rc2249173041@nixpkgs.nixlore.dev>
In-Reply-To: <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.patch.714bda6a2b37@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2249173041
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ho/homarr/package.nix b/pkgs/by-name/ho/homarr/package.nix
> @@ -0,0 +1,109 @@
> [...]
> +    install -m444 -D "${inter}/share/fonts/truetype/InterVariable.ttf" apps/nextjs/src/app/Inter.ttf
> +  '';
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    pnpm build
> +    runHook postBuild
> +    ls -lah

```suggestion
```
