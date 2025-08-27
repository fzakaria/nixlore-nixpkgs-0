From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spotdl: 4.2.11 -> 4.4.1
Date: Wed, 27 Aug 2025 00:25:08 +0000
Message-ID: <431653.rc2302469182@nixpkgs.nixlore.dev>
In-Reply-To: <431653.patch.06d2b30b66d3@nixpkgs.nixlore.dev>
References: <431653@nixpkgs.nixlore.dev> <431653.patch.06d2b30b66d3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431653#discussion_r2302469182
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sp/spotdl/package.nix b/pkgs/by-name/sp/spotdl/package.nix
> @@ -7,17 +7,20 @@
> [...]
>      tag = "v${version}";
> -    hash = "sha256-9PlqnpUlV5b8g+lctGjVL1Xgf25SS5xqkDaa1bSlxpk=";
> +    hash = "sha256-/ISxVYU+rfsgtS01E4wFNKztahT+0kadscB6SrZeUPE=";
>    };
>  
> -  build-system = with python3.pkgs; [ poetry-core ];
> +  build-system = with python3.pkgs; [
> +    poetry-core

```suggestion
```
https://github.com/spotDL/spotify-downloader/blob/v4.4.1/pyproject.toml#L99
