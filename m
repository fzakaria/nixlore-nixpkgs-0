From: "felbinger" <felbinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitfourchette: init at 1.11.0
Date: Sun, 19 Jul 2026 23:04:49 +0000
Message-ID: <533880.rc3611528047@nixpkgs.nixlore.dev>
In-Reply-To: <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
References: <533880@nixpkgs.nixlore.dev> <533880.patch.0b63acf0db65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533880#discussion_r3611528047
X-GitHub-Login: felbinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gi/gitfourchette/package.nix b/pkgs/by-name/gi/gitfourchette/package.nix
> @@ -0,0 +1,118 @@
> [...]
> +  nativeBuildInputs = [
> +    imagemagick
> +    qt6.wrapQtAppsHook
> +  ];
> +  propagatedBuildInputs = [ hicolor-icon-theme ];
> +
> +  dependencies =
> +    with python3Packages;

```suggestion
```
