From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 16:42:58 +0000
Message-ID: <475728.rc2656483046@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656009174@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656009174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656483046
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +  installPhase = ''
> +    runHook preInstall
> +
> +    mkdir -p $out/share/pince
> +    cp -r * $out/share/pince/
> +
> +    mkdir -p $out/bin
> +    makeWrapper ${pythonEnv}/bin/python $out/bin/pince \

see https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/be/better-control/package.nix
