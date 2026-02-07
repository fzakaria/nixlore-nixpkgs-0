From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iptsd: build all debug tools
Date: Sat, 07 Feb 2026 04:11:24 +0000
Message-ID: <487830.rc2776981036@nixpkgs.nixlore.dev>
In-Reply-To: <487830.patch.1f8295292b00@nixpkgs.nixlore.dev>
References: <487830@nixpkgs.nixlore.dev> <487830.patch.1f8295292b00@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487830#discussion_r2776981036
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ip/iptsd/package.nix b/pkgs/by-name/ip/iptsd/package.nix
> @@ -63,7 +67,7 @@ stdenv.mkDerivation (finalAttrs: {
>    mesonFlags = [
>      "-Dservice_manager=systemd"
>      "-Dsample_config=false"
> -    "-Ddebug_tools="
> +    "-Ddebug_tools=show,calibrate"

How about we add all dependencies needed for the default?

```suggestion
```
