From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib45d: fix gcc153+ compilation
Date: Mon, 21 Sep 2026 14:03:47 +0000
Message-ID: <565379.rc4062868501@nixpkgs.nixlore.dev>
In-Reply-To: <565379.patch.3d319bcad95d@nixpkgs.nixlore.dev>
References: <565379@nixpkgs.nixlore.dev> <565379.patch.3d319bcad95d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565379#discussion_r4062868501
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/lib45d/package.nix b/pkgs/by-name/li/lib45d/package.nix
> @@ -6,21 +6,16 @@
>  }:
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "lib45d";
> -  version = "0.3.6";
> +  version = "0-unstable-2024-01-29";

```suggestion
  version = "0.3.6-unstable-2024-01-29";
```
