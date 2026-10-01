From: "AlexAntonik" <AlexAntonik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gerbil*: license asl20 -> asl20 AND lgpl21Only
Date: Thu, 01 Oct 2026 13:45:59 +0000
Message-ID: <568990.rc4156064552@nixpkgs.nixlore.dev>
In-Reply-To: <568990.patch.f415bd086e41@nixpkgs.nixlore.dev>
References: <568990@nixpkgs.nixlore.dev> <568990.patch.f415bd086e41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568990#discussion_r4156064552
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gerbil/gerbil-leveldb.nix b/pkgs/development/compilers/gerbil/gerbil-leveldb.nix
> @@ -28,7 +28,12 @@
>    meta = {
>      description = "LevelDB bindings for Gerbil";
>      homepage = "https://github.com/mighty-gerbils/gerbil-leveldb";
> -    license = lib.licenses.asl20;
> +    license =
> +      with lib.license;

```suggestion
      with lib.licenses;
```
