From: "chillcicada" <chillcicada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bettbox: init at 1.20.3
Date: Sat, 22 Aug 2026 13:00:07 +0000
Message-ID: <555131.rc3836085328@nixpkgs.nixlore.dev>
In-Reply-To: <555131.rc3836048580@nixpkgs.nixlore.dev>
References: <555131@nixpkgs.nixlore.dev> <555131.rc3836048580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555131#discussion_r3836085328
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/be/bettbox/package.nix b/pkgs/by-name/be/bettbox/package.nix
> @@ -0,0 +1,194 @@
> [...]
> +      buildPhase = ''
> +        runHook preBuild
> +
> +        mkdir -p $out/bin
> +        go build -ldflags="-w -s" -tags=with_gvisor -o $out/bin/BettboxCore
> +
> +        runHook postBuild
> +      '';

~~can standard attributes specify the output? i haven't found it in the manual~~
