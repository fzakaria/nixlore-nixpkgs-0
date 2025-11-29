From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: preload: Not doing anything?
Date: Sat, 29 Nov 2025 03:25:23 +0000
Message-ID: <465407.c3590947568@nixpkgs.nixlore.dev>
In-Reply-To: <465407@nixpkgs.nixlore.dev>
References: <465407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/465407#issuecomment-3590947568
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@httpdev feel free to ignore the user above, they've been doing this across multiple issues/PRs.

IMO your modifications didn't make sense either; unless you're running binaries directly from `/nix/store`, or if preload effectively resolves symlinks, I would expect you to be running stuff from `/run/current-system/sw/bin` and so on. You may need to try adding `/run/current-system/` or some subdir. Though obviously this is still a packaging issue (as well as the issue that manpages are not generated correctly).

@LDprg would you be willing to submit or approve a PR that removes as maintainer then, since you don't use it? This isn't to "take the package away from you" or something - just to most accurately reflect the state of the package's/module's maintenance. Or, possibly the package/module should be dropped entirely if no one is using it.
