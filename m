From: "IogaMaster" <IogaMaster@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update package.nix
Date: Mon, 01 Jun 2026 01:17:53 +0000
Message-ID: <525868.rc3331250631@nixpkgs.nixlore.dev>
In-Reply-To: <525868.patch.9b5ada624912@nixpkgs.nixlore.dev>
References: <525868@nixpkgs.nixlore.dev> <525868.patch.9b5ada624912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525868#discussion_r3331250631
X-GitHub-Login: IogaMaster
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dethrace/package.nix b/pkgs/by-name/de/dethrace/package.nix
> @@ -9,7 +9,7 @@
>  
>  stdenv.mkDerivation (finalAttrs: {
>    pname = "dethrace";
> -  version = "0.9.0";
> +  version = "1.0.0";

```suggestion
  version = "0.10.1";
```

Dethrace does not have a 1.0.0 version:
The latest is 0.10.1
https://github.com/dethrace-labs/dethrace/releases/tag/v0.10.1
