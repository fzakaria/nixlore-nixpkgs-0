From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:32:47 +0000
Message-ID: <567985.rc4126253809@nixpkgs.nixlore.dev>
In-Reply-To: <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.patch.8d8f6400a4cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126253809
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/so/sockseek/package.nix b/pkgs/by-name/so/sockseek/package.nix
> @@ -0,0 +1,61 @@
> [...]
> +    icu
> +    libgcc
> +    openssl
> +    gccNGPackages.libstdcxx
> +    zlib
> +  ];
> +
> +  selfContainedBuild = true;

is `selfContainedBuild` needed? in nixpkgs, I think a framework-dependandt build would be preferred
