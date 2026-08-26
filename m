From: "MysaaJava" <MysaaJava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] sm64ap: init at 0-unstable-2026-07-27
Date: Wed, 26 Aug 2026 17:59:52 +0000
Message-ID: <556081.rc3865391044@nixpkgs.nixlore.dev>
In-Reply-To: <556081.rc3859316722@nixpkgs.nixlore.dev>
References: <556081@nixpkgs.nixlore.dev> <556081.rc3859316722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556081#discussion_r3865391044
X-GitHub-Login: MysaaJava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sm/sm64ap/package.nix b/pkgs/by-name/sm/sm64ap/package.nix
> @@ -0,0 +1,139 @@
> [...]
> +    ln -s ${baseRom} ./baserom.${region}.z64
> +  '';
> +
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/bin
> +    cp build/${region}_pc/sm64.${region}.f3dex2e $out/bin/sm64ex

By default, the program builds itsefl as sm64ex, that's why i left it like this. I think it makes sense as this is not another program but just a rename a "mod" of the program.
