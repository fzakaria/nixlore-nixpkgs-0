From: "jackrosenberg" <jackrosenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flaca: 3.5.3 -> 3.6.1
Date: Mon, 20 Apr 2026 09:03:01 +0000
Message-ID: <505430.rc3109464336@nixpkgs.nixlore.dev>
In-Reply-To: <505430.patch.d48207170337@nixpkgs.nixlore.dev>
References: <505430@nixpkgs.nixlore.dev> <505430.patch.d48207170337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505430#discussion_r3109464336
X-GitHub-Login: jackrosenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/fl/flaca/package.nix b/pkgs/by-name/fl/flaca/package.nix
> @@ -7,18 +7,18 @@
> [...]
> -  version = "3.5.3";
> +  version = "3.6.1";
>  
>    lockFile = fetchurl {
>      url = "https://github.com/Blobfolio/flaca/releases/download/v${finalAttrs.version}/Cargo.lock";
> -    hash = "sha256-NNeq8qr+z0s98mgFYyUu9aNRqaAi2CZfQx0vQzSzOc8=";
> +    hash = "sha256-GNpL51rx3na+ECHUl0JAUQJBRQQ12Ubg4RIhNfXxMRQ=";
>    };

Would you mind asking upstream to commit the `cargo.lock`? This saves us a couple hundred lines and would simplify the package as well :).
