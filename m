From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalamine: add setup hook and helper functions
Date: Fri, 17 Jul 2026 22:56:45 +0000
Message-ID: <542443.rc3606758940@nixpkgs.nixlore.dev>
In-Reply-To: <542443.r4726732857@nixpkgs.nixlore.dev>
References: <542443@nixpkgs.nixlore.dev> <542443.r4726732857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542443#discussion_r3606758940
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ka/kalamine/functions.nix b/pkgs/by-name/ka/kalamine/functions.nix
> @@ -0,0 +1,106 @@
> +{ pkgs, lib }:

```suggestion
{ callPackage, lib }:
```
