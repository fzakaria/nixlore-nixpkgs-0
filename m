From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 14:49:09 +0000
Message-ID: <568656.rc4145948107@nixpkgs.nixlore.dev>
In-Reply-To: <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4145948107
X-GitHub-Login: MiniHarinn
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
> +    (lib.cmakeFeature "COMRADE_CRYPTO" "auto")
> +    (lib.cmakeBool "BUILD_TESTING" false)

iirc, cmake hook already set this for you.
