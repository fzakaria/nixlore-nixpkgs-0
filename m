From: "egorkonovalov" <egorkonovalov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] anki: fix importing file crash
Date: Fri, 30 Jan 2026 12:33:58 +0000
Message-ID: <481574.rc2746072419@nixpkgs.nixlore.dev>
In-Reply-To: <481574.rc2728493401@nixpkgs.nixlore.dev>
References: <481574@nixpkgs.nixlore.dev> <481574.rc2728493401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481574#discussion_r2746072419
X-GitHub-Login: egorkonovalov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/an/anki/package.nix b/pkgs/by-name/an/anki/package.nix
> @@ -150,6 +154,8 @@ python3Packages.buildPythonApplication rec {
>    ]
>    ++ lib.optional stdenv.hostPlatform.isLinux qt6.qtwayland;
>  
> +  dontWrapGApps = true;

Done
