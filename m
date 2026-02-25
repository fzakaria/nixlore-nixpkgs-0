From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pywlroots: drop
Date: Wed, 25 Feb 2026 17:51:19 +0000
Message-ID: <494077.rc2854499511@nixpkgs.nixlore.dev>
In-Reply-To: <494077.patch.180ce0562e39@nixpkgs.nixlore.dev>
References: <494077@nixpkgs.nixlore.dev> <494077.patch.180ce0562e39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494077#discussion_r2854499511
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16061,8 +16061,6 @@ self: super: with self; {
>  
>    pywizlight = callPackage ../development/python-modules/pywizlight { };
>  
> -  pywlroots = callPackage ../development/python-modules/pywlroots { wlroots = pkgs.wlroots_0_17; };

An python alias please.
