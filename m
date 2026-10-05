From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 13:30:08 +0000
Message-ID: <556193.rc4184524283@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4181066042@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4181066042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4184524283
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,132 @@
> [...]
> +      '';
> +
> +      meta = {
> +        description = "Apple's Metal compiler toolchain (metal, metallib)";
> +        homepage = "https://developer.apple.com/metal/tools/";
> +        license = lib.licenses.unfree;
> +        platforms = lib.platforms.darwin;
> +        maintainers = [ lib.maintainers.maxbrunet ];

done, thank you!
