From: "tebriel" <tebriel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homarr: init at 1.31.0
Date: Sat, 02 Aug 2025 15:23:08 +0000
Message-ID: <430235.rc2249283319@nixpkgs.nixlore.dev>
In-Reply-To: <430235.rc2249173041@nixpkgs.nixlore.dev>
References: <430235@nixpkgs.nixlore.dev> <430235.rc2249173041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430235#discussion_r2249283319
X-GitHub-Login: tebriel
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

debugging, forgot to remove
