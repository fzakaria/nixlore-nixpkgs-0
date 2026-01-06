From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Tue, 06 Jan 2026 09:13:10 +0000
Message-ID: <477297.rc2664214862@nixpkgs.nixlore.dev>
In-Reply-To: <477297.rc2663617868@nixpkgs.nixlore.dev>
References: <477297@nixpkgs.nixlore.dev> <477297.rc2663617868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477297#discussion_r2664214862
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/cm/cmake-language-server/package.nix b/pkgs/by-name/cm/cmake-language-server/package.nix
> @@ -11,7 +11,15 @@
>    versionCheckHook,
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  pythonPackages = python3Packages.overrideScope (

No.
