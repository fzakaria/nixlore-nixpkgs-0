From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 23:10:33 +0000
Message-ID: <437306.rc2302347246@nixpkgs.nixlore.dev>
In-Reply-To: <437306.patch.c2791d5dd4c5@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.patch.c2791d5dd4c5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2302347246
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8729,6 +8729,8 @@ self: super: with self; {
>  
>    lsprotocol = callPackage ../development/python-modules/lsprotocol { };
>  
> +  lsprotocol2023 = callPackage ../development/python-modules/lsprotocol/2023.nix { };

How about we name this `lsprotocol_2023`?
