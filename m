From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] various: move qt6 applications to by-name (easy cases)
Date: Fri, 23 Jan 2026 19:10:37 +0000
Message-ID: <476463.rc2722491391@nixpkgs.nixlore.dev>
In-Reply-To: <476463.patch.abe9c02e412a@nixpkgs.nixlore.dev>
References: <476463@nixpkgs.nixlore.dev> <476463.patch.abe9c02e412a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476463#discussion_r2722491391
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
> @@ -48,11 +48,11 @@ python3Packages.buildPythonApplication rec {
> [...]
> -    qt6.wrapQtAppsHook
> -    qt6.qtbase
> +    qt6Packages.wrapQtAppsHook
> +    qt6Packages.qtbase
>    ];
>  
> -  buildInputs = [ qt6.qtwayland ];
> +  buildInputs = [ qt6Packages.qtwayland ];

```suggestion
  buildInputs = [ qt6.qtwayland ];
```
