From: "colinxu2020" <colinxu2020@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] treewide: fix licenses
Date: Sat, 14 Nov 2026 06:44:23 +0000
Message-ID: <587622.rc4572028678@nixpkgs.nixlore.dev>
In-Reply-To: <587622.rc4566051619@nixpkgs.nixlore.dev>
References: <587622@nixpkgs.nixlore.dev> <587622.rc4566051619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587622#discussion_r4572028678
X-GitHub-Login: colinxu2020
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ap/apio/package.nix b/pkgs/by-name/ap/apio/package.nix
> @@ -79,7 +79,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      description = "Open source ecosystem for open FPGA boards";
>      mainProgram = "apio";
>      homepage = "https://github.com/FPGAwars/apio";
> -    license = lib.licenses.gpl2Only;
> +    license = lib.licenses.gpl3Only;

Thanks, Resolved in 0cbec95.
