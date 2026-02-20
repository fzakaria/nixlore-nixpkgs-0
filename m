From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_mozillavpn:_2.32.0_=E2=86=92_2.33.1?=
Date: Fri, 20 Feb 2026 03:10:18 +0000
Message-ID: <488877.rc2831141381@nixpkgs.nixlore.dev>
In-Reply-To: <488877.rc2830744231@nixpkgs.nixlore.dev>
References: <488877@nixpkgs.nixlore.dev> <488877.rc2830744231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488877#discussion_r2831141381
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/mozillavpn/package.nix b/pkgs/by-name/mo/mozillavpn/package.nix
> @@ -23,20 +24,15 @@
> [...]
>      owner = "mozilla-mobile";
>      repo = "mozilla-vpn-client";
>      tag = "v${finalAttrs.version}";
>      fetchSubmodules = true;
> -    hash = "sha256-STp/BCh3gELF0UgkMF2uUV9U5JgTNsqoh+Cog8fQy2c=";
> +    hash = "sha256-DsartzFmJFmG++seImaZXnCKZurFXtxTGmSX7DeK3M8=";
>    };
>    patches = [

This `patches` variable is `inherit`ed in multiple places, so I prefer to leave it present and empty, as [previously discussed](https://github.com/NixOS/nixpkgs/pull/378130#discussion_r1936368780).
