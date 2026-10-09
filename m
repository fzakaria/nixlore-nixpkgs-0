From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hypseus-singe: 2.12.0 -> 3.0.2
Date: Fri, 09 Oct 2026 20:43:08 +0000
Message-ID: <553156.rc4234386449@nixpkgs.nixlore.dev>
In-Reply-To: <553156.patch.fa7956b57c9c@nixpkgs.nixlore.dev>
References: <553156@nixpkgs.nixlore.dev> <553156.patch.fa7956b57c9c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553156#discussion_r4234386449
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hy/hypseus-singe/package.nix b/pkgs/by-name/hy/hypseus-singe/package.nix
> @@ -8,29 +8,31 @@
> [...]
> +  sdl3-ttf,
> +  zlib,
>  }:
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "hypseus-singe";
> -  version = "2.12.0";
> +  version = "3.0.1";

```suggestion
  version = "3.0.2";
```
