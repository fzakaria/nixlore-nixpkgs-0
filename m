From: "mfrw" <mfrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tailscale: 1.92.3 -> 1.92.4
Date: Sat, 03 Jan 2026 11:57:56 +0000
Message-ID: <476474.rc2658884701@nixpkgs.nixlore.dev>
In-Reply-To: <476474.patch.c777297ea9df@nixpkgs.nixlore.dev>
References: <476474@nixpkgs.nixlore.dev> <476474.patch.c777297ea9df@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476474#discussion_r2658884701
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/tailscale/package.nix b/pkgs/by-name/ta/tailscale/package.nix
> @@ -24,7 +24,7 @@
>  
>  buildGoModule (finalAttrs: {
>    pname = "tailscale";
> -  version = "1.92.3";
> +  version = "1.92.4";

It seems a few tests are failing on `aarch64-linux`
