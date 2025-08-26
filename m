From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 23:15:45 +0000
Message-ID: <437306.rc2302354583@nixpkgs.nixlore.dev>
In-Reply-To: <437306.rc2302347246@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev> <437306.rc2302347246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306#discussion_r2302354583
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8729,6 +8729,8 @@ self: super: with self; {
>  
>    lsprotocol = callPackage ../development/python-modules/lsprotocol { };
>  
> +  lsprotocol2023 = callPackage ../development/python-modules/lsprotocol/2023.nix { };

I was considering that until I realized that only there were only 35 matches for `_[0-9]` and 1217 matches for `[a-z][0-9]` in `pkgs/top-level/python-packages.nix`. So I decided to remove the underscore for consistency.
