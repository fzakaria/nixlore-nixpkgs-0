From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Sat, 03 Jan 2026 22:44:53 +0000
Message-ID: <475728.rc2659192389@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656009174@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656009174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2659192389
X-GitHub-Login: yuannan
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

Managed to change to python build system. It wasn't actually that hard 🤦. I just had to change things a little bit at once.
