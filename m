From: "maxbrunet" <maxbrunet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.metal-toolchain: init at 32023.921
Date: Sun, 20 Sep 2026 15:51:24 +0000
Message-ID: <556193.rc4057345522@nixpkgs.nixlore.dev>
In-Reply-To: <556193.rc4056764023@nixpkgs.nixlore.dev>
References: <556193@nixpkgs.nixlore.dev> <556193.rc4056764023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556193#discussion_r4057345522
X-GitHub-Login: maxbrunet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/metal-toolchain/default.nix b/pkgs/os-specific/darwin/metal-toolchain/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +      oldAttrs:
> +      oldAttrs
> +      // {
> +        pname = "metal-toolchain";
> +        inherit version;
> +        inherit meta;
> +      }
> +    );

Good suggestion, I also linked the man pages
