From: "JuneStepp" <JuneStepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] anki: fix importing file crash
Date: Mon, 26 Jan 2026 17:12:14 +0000
Message-ID: <481574.rc2728493401@nixpkgs.nixlore.dev>
In-Reply-To: <481574.patch.195698b45cfd@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev> <481574.patch.195698b45cfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574#discussion_r2728493401
X-GitHub-Login: JuneStepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -150,6 +154,8 @@ python3Packages.buildPythonApplication rec {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
>  
> +  dontWrapGApps = true;

nitpick: would be nice to have this in the same place as `dontWrapQtApps`.
