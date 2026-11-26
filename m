From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] routinator: 0.16.1 -> 0.16.2
Date: Thu, 26 Nov 2026 22:43:34 +0000
Message-ID: <593234.rc4713931966@nixpkgs.nixlore.dev>
In-Reply-To: <593234.rc4705245277@nixpkgs.nixlore.dev>
References: <593234@nixpkgs.nixlore.dev> <593234.rc4705245277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593234#discussion_r4713931966
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ro/routinator/package.nix b/pkgs/by-name/ro/routinator/package.nix
> @@ -9,20 +9,24 @@
> [...]
> -  cargoHash = "sha256-A4DbwsJrWBsHQqR3xteR974lui61c0OWBkj/d3I2ApI=";
> +  cargoHash = "sha256-ljIe4O2D66wUDTR/hZO+8OFR7qeF5D/qVaZSlf3BZ1g=";
>  
>    nativeBuildInputs = [ pkg-config ];
>    buildInputs = [ aws-lc ];
>  
> +  env = {
> +    OPENSSL_NO_VENDOR = 1;

It now builds without that env (rebased against fresh origin/master), yesterday my build broke without it. :shrug:
