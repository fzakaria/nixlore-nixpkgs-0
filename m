From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyprlax: init at 1.3.2
Date: Tue, 30 Sep 2025 14:16:45 +0000
Message-ID: <447482.rc2391700137@nixpkgs.nixlore.dev>
In-Reply-To: <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
References: <447482@nixpkgs.nixlore.dev> <447482.patch.e4d4cfae705c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447482#discussion_r2391700137
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hyprlax/package.nix b/pkgs/by-name/hy/hyprlax/package.nix
> @@ -0,0 +1,52 @@
> [...]
> +    make
> +  '';
> +
> +  installPhase = ''
> +    mkdir -p $out/bin
> +    install -Dm755 hyprlax $out/bin/hyprlax
> +    install -Dm755 hyprlax-ctl $out/bin/hyprlax-ctl
> +  '';

what's the point? the Makefile already has an `install` target: https://github.com/sandwichfarm/hyprlax/blob/v1.3.2/Makefile#L86-L88
