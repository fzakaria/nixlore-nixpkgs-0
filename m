From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libjuice: init at 1.7.3
Date: Wed, 30 Sep 2026 11:37:07 +0000
Message-ID: <568371.rc4144125927@nixpkgs.nixlore.dev>
In-Reply-To: <568371.patch.72f58cfa7774@nixpkgs.nixlore.dev>
References: <568371@nixpkgs.nixlore.dev> <568371.patch.72f58cfa7774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568371#discussion_r4144125927
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/libjuice/package.nix b/pkgs/by-name/li/libjuice/package.nix
> @@ -0,0 +1,40 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +  ];
> +
> +  cmakeFlags = [
> +    "-DUSE_NETTLE=OFF"

Why not use nettle for hashing? If this is the default why disable it, if this is not the default and nettle would not be used especially if nettle is not available, why explicitly disable it?
