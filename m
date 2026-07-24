From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renode: add aarch64-linux support
Date: Fri, 24 Jul 2026 17:06:55 +0000
Message-ID: <544880.rc3646954567@nixpkgs.nixlore.dev>
In-Reply-To: <544880.patch.f0ab3b8f15dc@nixpkgs.nixlore.dev>
References: <544880@nixpkgs.nixlore.dev> <544880.patch.f0ab3b8f15dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544880#discussion_r3646954567
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/re/renode/package.nix b/pkgs/by-name/re/renode/package.nix
> @@ -10,10 +10,21 @@
> [...]
>  let
> +  hostArch =
> +    if stdenv.hostPlatform.isx86 then
> +      "i386"
> +    else if stdenv.hostPlatform.isAarch64 then
> +      "aarch64"
> +    else if stdenv.hostPlatform.isAarch32 then
> +      "arm"

Do we need 32 bit?


```suggestion
```
