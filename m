From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] projtlauncher: init at 0.0.3
Date: Mon, 15 Dec 2025 16:01:14 +0000
Message-ID: <469082.rc2619994572@nixpkgs.nixlore.dev>
In-Reply-To: <469082.patch.84fa7cc661b8@nixpkgs.nixlore.dev>
References: <469082@nixpkgs.nixlore.dev> <469082.patch.84fa7cc661b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469082#discussion_r2619994572
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pr/projtlauncher/package.nix b/pkgs/by-name/pr/projtlauncher/package.nix
> @@ -0,0 +1,134 @@
> [...]
> +
> +  paths = [ projtlauncher' ];
> +
> +  nativeBuildInputs = [ kdePackages.wrapQtAppsHook ];
> +
> +  buildInputs = [
> +    kdePackages.qtbase
> +    kdePackages.qtsvg

```suggestion
  nativeBuildInputs = [ qt6.wrapQtAppsHook ];

  buildInputs = [
    qt6.qtbase
    qt6.qtsvg
```
