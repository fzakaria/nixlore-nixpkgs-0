From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashcards: init at 0-unstable-2025-10-11
Date: Sat, 18 Oct 2025 02:30:48 +0000
Message-ID: <453073.rc2441531999@nixpkgs.nixlore.dev>
In-Reply-To: <453073.patch.eff54c0ad5a4@nixpkgs.nixlore.dev>
References: <453073@nixpkgs.nixlore.dev> <453073.patch.eff54c0ad5a4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453073#discussion_r2441531999
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ha/hashcards/package.nix b/pkgs/by-name/ha/hashcards/package.nix
> @@ -0,0 +1,37 @@
> [...]
> +    pkg-config
> +  ];
> +
> +  # For some reason, the pkg-config hook does not work for openssl
> +  PKG_CONFIG_PATH = "${openssl.dev}/lib/pkgconfig";
> +
> +  meta = {
> +    description = "A plain text-based spaced repetition system";

https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#meta-attributes
