From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 2.7.4 -> 2.7.9
Date: Fri, 03 Apr 2026 05:34:00 +0000
Message-ID: <504701.rc3031514055@nixpkgs.nixlore.dev>
In-Reply-To: <504701.patch.0baed7af4cb6@nixpkgs.nixlore.dev>
References: <504701@nixpkgs.nixlore.dev> <504701.patch.0baed7af4cb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504701#discussion_r3031514055
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/deno/fetchers.nix b/pkgs/by-name/de/deno/fetchers.nix
> @@ -11,7 +11,7 @@
>      args:
>      fetchurl {
>        name = "librusty_v8-${args.version}";
> -      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";
> +      url = "https://github.com/denoland/rusty_v8/releases/download/v${args.version}/librusty_v8_simdutf_release_${stdenv.hostPlatform.rust.rustcTarget}.a.gz";

Looks like the update script also needs to be changed?

https://github.com/NixOS/nixpkgs/blob/6e48b2865e9f5cc0c95abae887968df7881359a9/pkgs/by-name/de/deno/update/librusty_v8.ts#L29
