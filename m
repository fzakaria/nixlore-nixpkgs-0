From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Wed, 14 Jan 2026 22:09:18 +0000
Message-ID: <475728.rc2692241213@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2689093499@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2689093499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2692241213
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,183 @@
> [...]
> +
> +  dontUseCmakeConfigure = true;
> +
> +  buildPhase = ''
> +    runHook preBuild
> +
> +    # libscanmem
> +    pushd libscanmem-PINCE

I don't think this can work as I have to work in other dirs to build the entire project. If you have an example I would happy to have a look.
