From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: 0.7.1 -> 0.8.0; add update script
Date: Sat, 01 Aug 2026 19:56:39 +0000
Message-ID: <542998.rc3696504826@nixpkgs.nixlore.dev>
In-Reply-To: <542998.rc3696497091@nixpkgs.nixlore.dev>
References: <542998@nixpkgs.nixlore.dev> <542998.rc3696497091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542998#discussion_r3696504826
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-unwrapped/update.sh b/pkgs/by-name/ph/phira-unwrapped/update.sh
> @@ -0,0 +1,16 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -p nix-update -i bash

I don't usually see update scripts in nixpkgs include every single used software in the nix-shell shebang. If we do that, maybe we should also add `--pure`?
