From: "MiniHarinn" <MiniHarinn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] comrade: init at 0.2.2
Date: Wed, 30 Sep 2026 14:50:44 +0000
Message-ID: <568656.rc4145966002@nixpkgs.nixlore.dev>
In-Reply-To: <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
References: <568656@nixpkgs.nixlore.dev> <568656.patch.08d6c0da3f9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568656#discussion_r4145966002
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/comrade/package.nix b/pkgs/by-name/co/comrade/package.nix
> @@ -0,0 +1,60 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    ninja
> +    pkg-config
> +  ];
> +
> +  cmakeFlags = [
> +    (lib.cmakeFeature "COMRADE_CRYPTO" "auto")

I took a quick peek at upstream's cmakelists, and it seems like this is already [upstream's default](https://github.com/dangowrt/comrade/blob/v0.2.2/CMakeLists.txt#L230-L231).
