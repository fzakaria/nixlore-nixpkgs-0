From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] minimal-bootstrap: Support x86_64-linux
Date: Sat, 13 Dec 2025 03:20:56 +0000
Message-ID: <469294.rc2616025898@nixpkgs.nixlore.dev>
In-Reply-To: <469294.patch.42d26b098407@nixpkgs.nixlore.dev>
References: <469294@nixpkgs.nixlore.dev> <469294.patch.42d26b098407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469294#discussion_r2616025898
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix b/pkgs/os-specific/linux/minimal-bootstrap/tinycc/mes.nix
> @@ -14,12 +14,12 @@
> [...]
> -  rev = "86f3d8e33105435946383aee52487b5ddf918140";
> +  version = "unstable-2025-12-03";
> +  rev = "cb41cbfe717e4c00d7bb70035cda5ee5f0ff9341";
>  
>    tarball = fetchurl {
>      url = "https://repo.or.cz/tinycc.git/snapshot/${rev}.tar.gz";
> -    sha256 = "11idrvbwfgj1d03crv994mpbbbyg63j1k64lw1gjy7mkiifw2xap";
> +    sha256 = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";

```suggestion
    hash = "sha256-MRuqq3TKcfIahtUWdhAcYhqDiGPkAjS8UTMsDE+/jGU=";
```
