From: "Kupac" <Kupac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.netboost: mark broken
Date: Mon, 27 Jul 2026 08:48:21 +0000
Message-ID: <546114.rc3655645330@nixpkgs.nixlore.dev>
In-Reply-To: <546114.patch.5446c88be7cb@nixpkgs.nixlore.dev>
References: <546114@nixpkgs.nixlore.dev> <546114.patch.5446c88be7cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546114#discussion_r3655645330
X-GitHub-Login: Kupac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
> @@ -1964,6 +1964,7 @@ let
>      "NetLogoR"
>      "av"
>      "minired" # deprecated on CRAN
> +    "netboost"

```suggestion
    "netboost" # tries to write in nix store on load
```
