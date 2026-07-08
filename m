From: "temidaradev" <temidaradev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kopuz: 0.8.2 -> 0.9.0
Date: Wed, 08 Jul 2026 10:31:58 +0000
Message-ID: <539021.rc3543188902@nixpkgs.nixlore.dev>
In-Reply-To: <539021.rc3537292134@nixpkgs.nixlore.dev>
References: <539021@nixpkgs.nixlore.dev> <539021.rc3537292134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539021#discussion_r3543188902
X-GitHub-Login: temidaradev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ko/kopuz/package.nix b/pkgs/by-name/ko/kopuz/package.nix
> @@ -24,20 +25,38 @@
> [...]
> +    "aarch64-apple-darwin" = "1sh0y3dq0llz6hfx8qgx13sc6vjbw1xzzwfrl236wx8f9w7x1nzn";
> +    "x86_64-apple-darwin" = "1h0j3qw5ad2c83mh36pr18s1vp598rscj3zzxpl7vynzj6q321s3";
> +    "aarch64-unknown-linux-gnu" = "0nli54vqcrfh9nkz7ma7230k0xmhcrk0jmfbyxcp3rxybarygvxy";
> +    "x86_64-unknown-linux-gnu" = "0pdp6h7vbjvq5l9lh25qilmp6xrxg7mj8m263h44f0lv9swnqix6";
> +  };
> +  librustyV8 = fetchurl {
> +    url = "https://github.com/denoland/rusty_v8/releases/download/v${rustyV8Version}/librusty_v8_release_${rustyV8Target}.a.gz";
> +    sha256 =

done
