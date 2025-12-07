From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.bugwarrior: 1.8.0 -> 2.0.0
Date: Sun, 07 Dec 2025 18:21:53 +0000
Message-ID: <465130.rc2596499745@nixpkgs.nixlore.dev>
In-Reply-To: <465130.r3549478008@nixpkgs.nixlore.dev>
References: <465130@nixpkgs.nixlore.dev> <465130.r3549478008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465130#discussion_r2596499745
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2257,8 +2257,6 @@ self: super: with self; {
>  
>    bugsnag = callPackage ../development/python-modules/bugsnag { };
>  
> -  bugwarrior = callPackage ../development/python-modules/bugwarrior { };

Add an entry to `python-aliases.nix`.
