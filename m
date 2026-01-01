From: "yuannan" <yuannan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pince: init at 0.4.5
Date: Thu, 01 Jan 2026 12:03:51 +0000
Message-ID: <475728.rc2656311501@nixpkgs.nixlore.dev>
In-Reply-To: <475728.rc2656010807@nixpkgs.nixlore.dev>
References: <475728@nixpkgs.nixlore.dev> <475728.rc2656010807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475728#discussion_r2656311501
X-GitHub-Login: yuannan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pince/package.nix b/pkgs/by-name/pi/pince/package.nix
> @@ -0,0 +1,195 @@
> [...]
> +    cd libscanmem-PINCE
> +    cmake -DCMAKE_BUILD_TYPE=Release .
> +    make -j$NIX_BUILD_CORES
> +    cp libscanmem.so ../libpince/libscanmem/
> +    cp wrappers/scanmem.py ../libpince/libscanmem/
> +    cd ..
> +
> +    echo "Installing libptrscan..."

sorry, I didn't know that was part of the convention I'll remove it.
