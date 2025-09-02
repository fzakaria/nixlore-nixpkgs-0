From: "SudoWatson" <SudoWatson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty: Requiring confirmation to leave fresh terminal
Date: Tue, 02 Sep 2025 02:57:17 +0000
Message-ID: <439385.c3243628437@nixpkgs.nixlore.dev>
In-Reply-To: <439385@nixpkgs.nixlore.dev>
References: <439385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439385#issuecomment-3243628437
X-GitHub-Login: SudoWatson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I originally posted this issue in the kitty repo, but I was told it was a problem with the nix package and to post my issue here instead.

I set the above flag to `-1` (I think that's the default?)
I tested v0.42.1 on both my Linux Mint machine and my NixOS laptop, and they both required confirmation when closing the window and not running any commands (so this doesn't appear to be only on non-NixOS machines)
Tested v0.34.1 from apt repo and v0.42.1 binary installation on my Linux Mint machine and it closes without asking for confirmation when not running a program.

Setting the above flag to `1` has the same issue. Setting the above flag to `2` prevents the confirmation from showing, but also prevents it when I'm only running a single process in the terminal in general (for some reason /bin/bash no longer counts when running a command?)
