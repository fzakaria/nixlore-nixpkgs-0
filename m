From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yffi: init at 0.24.0
Date: Wed, 13 Aug 2025 10:46:47 +0000
Message-ID: <433309.rc2272932000@nixpkgs.nixlore.dev>
In-Reply-To: <433309.rc2272546430@nixpkgs.nixlore.dev>
References: <433309@nixpkgs.nixlore.dev> <433309.rc2272546430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433309#discussion_r2272932000
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/yf/yffi/package.nix b/pkgs/by-name/yf/yffi/package.nix
> @@ -0,0 +1,55 @@
> [...]
> +    cbindgen --config ./yffi/cbindgen.toml --crate yffi --output ./tests-ffi/include/libyrs.h --lang C
> +  '';
> +
> +  preInstall = ''
> +    mkdir -p $out/include
> +    cp ./tests-ffi/include/libyrs.h $out/include/
> +  '';
> +

So we need to keep this.
