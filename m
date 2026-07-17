From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Fri, 17 Jul 2026 22:57:06 +0000
Message-ID: <542443.rc3606761198@nixpkgs.nixlore.dev>
In-Reply-To: <542443.patch.835a38402866@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.patch.835a38402866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3606761198
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/tests.nix b/pkgs/by-name/ka/kalamine/tests.nix
> @@ -0,0 +1,149 @@
> +{ pkgs, lib }:

```suggestion
{ callPackage, lib }:
```
