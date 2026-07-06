From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Various peakrdl cleanups
Date: Mon, 06 Jul 2026 00:33:04 +0000
Message-ID: <538786.rc3525930223@nixpkgs.nixlore.dev>
In-Reply-To: <538786.patch.a66fe2a0cc78@nixpkgs.nixlore.dev>
References: <538786@nixpkgs.nixlore.dev> <538786.patch.a66fe2a0cc78@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538786#discussion_r3525930223
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -12935,7 +12935,7 @@ self: super: with self; {
>  
>    peacasso = callPackage ../development/python-modules/peacasso { };
>  
> -  peakrdl = callPackage ../development/python-modules/peakrdl { };
> +  peakrdl-cli = callPackage ../development/python-modules/peakrdl-cli { };

Needs to be ordered alphabetically.
