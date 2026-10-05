From: "DimitarNestorov" <DimitarNestorov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Mon, 05 Oct 2026 05:51:21 +0000
Message-ID: <556193.rc4181066042@nixpkgs.nixlore.dev>
In-Reply-To: <556193@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4181066042
X-GitHub-Login: DimitarNestorov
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

If you don't mind please add me as a maintainer as I'm planning to help out with adding new/old versions and also I will get pinged automatically if you open another Metal PR.
