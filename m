From: "jchv" <jchv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3.pkgs.pywlroots: drop
Date: Wed, 25 Feb 2026 18:33:50 +0000
Message-ID: <494077.rc2854690990@nixpkgs.nixlore.dev>
In-Reply-To: <494077.rc2854499511@nixpkgs.nixlore.dev>
References: <494077@nixpkgs.nixlore.dev> <494077.rc2854499511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494077#discussion_r2854690990
X-GitHub-Login: jchv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -16061,8 +16061,6 @@ self: super: with self; {
>  
>    pywizlight = callPackage ../development/python-modules/pywizlight { };
>  
> -  pywlroots = callPackage ../development/python-modules/pywlroots { wlroots = pkgs.wlroots_0_17; };

SGTM, I added one and amended, never done this before but hopefully this is good enough:

```diff
+  pywlroots = throw "pywlroots has been removed because it was no longer used by anything"; # added 2026-02-25
```
