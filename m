From: "Aleksanaa" <Aleksanaa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plater: migrate to by-name
Date: Fri, 01 Aug 2025 09:34:46 +0000
Message-ID: <428075.rc2247459795@nixpkgs.nixlore.dev>
In-Reply-To: <428075.patch.53479e04c4ad@nixpkgs.nixlore.dev>
References: <428075@nixpkgs.nixlore.dev> <428075.patch.53479e04c4ad@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428075#discussion_r2247459795
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pl/plater/package.nix b/pkgs/by-name/pl/plater/package.nix
> @@ -1,38 +1,37 @@
> [...]
> +  libsForQt5,
>  }:
>  
> -mkDerivation rec {
> +stdenv.mkDerivation rec {
>    pname = "plater";
> -  version = "2020-07-30";
> +  version = "2025-03-24";

```suggestion
  version = "1.0.0-unstable-2025-03-24";
```
