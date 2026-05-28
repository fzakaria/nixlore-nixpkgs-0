From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ta-lib: 0.4.0 -> 0.6.4, python3Packages.ta-lib: init at 0.6.8
Date: Thu, 28 May 2026 08:55:20 +0000
Message-ID: <488412.rc3316534292@nixpkgs.nixlore.dev>
In-Reply-To: <488412.patch.fe0ec4e48b02@nixpkgs.nixlore.dev>
References: <488412@nixpkgs.nixlore.dev> <488412.patch.fe0ec4e48b02@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488412#discussion_r3316534292
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ta/ta-lib/package.nix b/pkgs/by-name/ta/ta-lib/package.nix
> @@ -2,33 +2,42 @@
> [...]
> -    owner = "rafa-dot-el";
> -    repo = "talib";
> -    rev = finalAttrs.version;
> -    sha256 = "sha256-bIzN8f9ZiOLaVzGAXcZUHUh/v9z1U+zY+MnyjJr1lSw=";
> +    owner = "TA-lib";
> +    repo = "ta-lib";
> +    rev = "v${version}";
> +    sha256 = "sha256-aTRiScPNWsGDwJvumZXlMilvSDYZVDWgpeZ2F/S5WgQ=";

```
hash = "...";
```
