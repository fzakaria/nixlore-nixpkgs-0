From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phira{,-unwrapped,-free}: 0.7.1 -> 0.8.0; add update script
Date: Sun, 02 Aug 2026 11:31:49 +0000
Message-ID: <542998.rc3698861455@nixpkgs.nixlore.dev>
In-Reply-To: <542998.rc3696497091@nixpkgs.nixlore.dev>
References: <542998@nixpkgs.nixlore.dev> <542998.rc3696497091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542998#discussion_r3698861455
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ph/phira-unwrapped/update.sh b/pkgs/by-name/ph/phira-unwrapped/update.sh
> @@ -0,0 +1,16 @@
> +#!/usr/bin/env nix-shell
> +#!nix-shell -p nix-update -i bash

`--pure` is great IMO, but it will in turn require `cacert`. For many update scripts it will also make it so github tokens in the environment are not used.

Not a blocker, if you feel any of this is unnecessary then we can go ahead and merge :+1:
