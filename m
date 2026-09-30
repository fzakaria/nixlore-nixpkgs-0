From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 13:56:06 +0000
Message-ID: <568656.rc4145373593@nixpkgs.nixlore.dev>
In-Reply-To: <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4145373593
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +    cmake
> +    ninja
> +    pkg-config
> +  ];
> +
> +  cmakeFlags = [
> +    #  "-DBUILD_TESTING=OFF"
> +    "-DCOMRADE_CRYPTO=auto"

`cmakeFeature`
