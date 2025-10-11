From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arm-toolchain-embedded-bin: init at 21.1.0
Date: Sat, 11 Oct 2025 15:36:38 +0000
Message-ID: <442850.rc2422965490@nixpkgs.nixlore.dev>
In-Reply-To: <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
References: <442850@nixpkgs.nixlore.dev> <442850.patch.36628b5b7320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442850#discussion_r2422965490
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix b/pkgs/by-name/ar/arm-toolchain-embedded-bin/package.nix
> @@ -0,0 +1,130 @@
> [...]
> +let
> +  version = "21.1.0";
> +  pname = "arm-toolchain-for-embedded-bin";
> +  source =
> +    {
> +      "x86_64-linux" = {
> +        url = "https://github.com/arm/arm-toolchain/releases/download/release-${version}-ATfE/ATfE-${version}-Linux-x86_64.tar.xz";
> +        sha256 = "0vhwsilkl0sjwxmwk5mxc4k32h7jczx3j296wgyznms0dr19rda0";

We should use the newer hash argument and Sri hashes
