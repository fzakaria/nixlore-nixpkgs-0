From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sqlauncher: init at 0-unstable-2025-12-30; maintainers: add reylak
Date: Tue, 13 Jan 2026 23:37:36 +0000
Message-ID: <479519.rc2688456625@nixpkgs.nixlore.dev>
In-Reply-To: <479519.patch.a7d7545a0fbf@nixpkgs.nixlore.dev>
References: <479519@nixpkgs.nixlore.dev> <479519.patch.a7d7545a0fbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479519#discussion_r2688456625
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sq/sqlauncher/package.nix b/pkgs/by-name/sq/sqlauncher/package.nix
> @@ -0,0 +1,51 @@
> [...]
> +    repo = "SQLauncher";
> +    rev = "4a82d0f5d1394f3ff850297939b62357f7f3ce0f";
> +    hash = "sha256-9yMdJn+aMJQrkreEWkaTw0ZAtmNtTw50n2pXu3d9m6w=";
> +  };
> +
> +  nativeBuildInputs = [
> +    qt6.wrapQtAppsHook
> +    cmakeMinimal

```suggestion
    cmake
```
