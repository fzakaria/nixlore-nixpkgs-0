From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sockseek: init at 3.0.5
Date: Mon, 28 Sep 2026 19:45:48 +0000
Message-ID: <567985.rc4126354350@nixpkgs.nixlore.dev>
In-Reply-To: <567985.rc4126253809@nixpkgs.nixlore.dev>
References: <567985@nixpkgs.nixlore.dev> <567985.rc4126253809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567985#discussion_r4126354350
X-GitHub-Login: KFearsoff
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

It seems to be what the [Docker build does](https://github.com/fiso64/sockseek/blob/29ea7a09f76c9da731476b61c8f3574faa7109b8/Dockerfile#L15), but we aren't entirely familiar with the trade-offs and what Nixpkgs preference is, so can't provide a stronger argument than that.
