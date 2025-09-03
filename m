From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yandex-music: workaround of release circle
Date: Wed, 03 Sep 2025 14:08:41 +0000
Message-ID: <438943.rc2319107764@nixpkgs.nixlore.dev>
In-Reply-To: <438943.patch.648f1f96489c@nixpkgs.nixlore.dev>
References: <438943@nixpkgs.nixlore.dev> <438943.patch.648f1f96489c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438943#discussion_r2319107764
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ya/yandex-music/package.nix b/pkgs/by-name/ya/yandex-music/package.nix
> @@ -29,13 +29,13 @@ assert lib.assertMsg (trayStyle >= 1 && trayStyle <= 3) "Tray style must be with
> [...]
> +  version = "5.63.1";
> 
>    src = fetchFromGitHub {
>      owner = "cucumber-sp";
>      repo = "yandex-music-linux";
> -    rev = "v${version}";
> -    hash = "sha256-/PpIlje7wXHTEI/ymbPsX3k7uYNKMrcjHrmfnr6QNo4=";
> +    rev = "a2d9c7a0e52fe46582f1225ddb33eaf47f06fec2";

```suggestion
    # tags are retagged for some bug fixes
    rev = "a2d9c7a0e52fe46582f1225ddb33eaf47f06fec2";
```
