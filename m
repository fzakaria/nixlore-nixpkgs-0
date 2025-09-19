From: "acid-bong" <acid-bong@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] librepods: 0.1.0-unstable-2025-12-07 -> 0.2.0-alpha.2, nixos/librepods: init
Date: Fri, 19 Sep 2025 18:55:43 +0000
Message-ID: <444137.rc2364146541@nixpkgs.nixlore.dev>
In-Reply-To: <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
References: <444137@nixpkgs.nixlore.dev> <444137.patch.5c4a0a541a06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/444137#discussion_r2364146541
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/li/librepods/package.nix b/pkgs/by-name/li/librepods/package.nix
> @@ -0,0 +1,50 @@
> [...]
> +    repo = "librepods";
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-FnDYQ3EPx2hpeCCZvbf5PJo+KCj+YO+DNg+++UpZ7Xs=";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake
> +    kdePackages.wrapQtAppsHook

```suggestion
    qt6.wrapQtAppsHook
```
`kdePackages` and `qt6` are practically aliases at the moment, but i'd prefer consistency
