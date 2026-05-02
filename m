From: "PerchunPak" <PerchunPak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cyclopts: 4.10.2 -> 4.16.0
Date: Sat, 02 May 2026 19:52:19 +0000
Message-ID: <514199.rc3177140557@nixpkgs.nixlore.dev>
In-Reply-To: <514199.rc3177138935@nixpkgs.nixlore.dev>
References: <514199@nixpkgs.nixlore.dev> <514199.rc3177138935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514199#discussion_r3177140557
X-GitHub-Login: PerchunPak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/gh/gh-cherry-pick/package.nix b/pkgs/by-name/gh/gh-cherry-pick/package.nix
> @@ -25,6 +25,11 @@ python3Packages.buildPythonApplication (finalAttrs: {
>      httpx
>    ];
>  
> +  # upstream has strict dependency pins, but it doesn't break with slightly
> +  # newer/older versions
> +  #   (c) upstream maintainer

Like ©, but I will remove it
