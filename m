From: "Samasaur1" <Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sleepwatcher: init at 2.2.1
Date: Sat, 01 Nov 2025 19:55:31 +0000
Message-ID: <455927.rc2483892408@nixpkgs.nixlore.dev>
In-Reply-To: <455927.r3407700316@nixpkgs.nixlore.dev>
References: <455927@nixpkgs.nixlore.dev> <455927.r3407700316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455927#discussion_r2483892408
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/darwin-packages.nix b/pkgs/top-level/darwin-packages.nix
> @@ -118,6 +118,8 @@ makeScopeWithSplicing' {
>  
>          openwith = callPackage ../os-specific/darwin/openwith { };
>  
> +        sleepwatcher = callPackage ../os-specific/darwin/sleepwatcher { };

Despite being Darwin-specific this should go in `pkgs/by-name`: https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/README.md
