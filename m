From: "AlexandreTunstall" <AlexandreTunstall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] haskell.{compiler,packages}.microhs: init at 0.15.4.0
Date: Sat, 21 Mar 2026 00:09:04 +0000
Message-ID: <460845.rc2968471697@nixpkgs.nixlore.dev>
In-Reply-To: <460845.rc2545677050@nixpkgs.nixlore.dev>
References: <460845@nixpkgs.nixlore.dev> <460845.rc2545677050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460845#discussion_r2968471697
X-GitHub-Login: AlexandreTunstall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/microhs/boot.nix b/pkgs/development/compilers/microhs/boot.nix
> @@ -0,0 +1,50 @@
> [...]
> +  inherit (microhs-src) src;
> +
> +  patches = [ patches/hugs.patch ];
> +
> +  buildPhase = ''
> +    runHook preBuild
> +    runHook postBuild
> +  '';

Thanks, done.
