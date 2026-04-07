From: "apteryks" <apteryks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] makemkv: Fix icon in GNOME dash.
Date: Tue, 07 Apr 2026 01:27:13 +0000
Message-ID: <507248.c4195910325@nixpkgs.nixlore.dev>
In-Reply-To: <507248@nixpkgs.nixlore.dev>
References: <507248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507248#issuecomment-4195910325
X-GitHub-Login: apteryks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks! Patch LGTM, I can't really confirm anything since I can't reproduce the issue (not on GNOME right now). However, I do see that I can see the `_KDE_NET_WM_DESKTOP_FILE` xprop now after this patch, so I think it is working.
> 
> It looks like lint errors are occurring, probably because `nixfmt` would like `patches` to be broken out onto multiple lines. If you could run:
> 
> ```
> nix-shell -p nixfmt --run "nixfmt ./pkgs/by-name/ma/makemkv/package.nix"
> ```
> 
> ...then amend the commit, that would take care of it.
> 
> Nixpkgs is also really picky about the commit message. It wants them to not end in a period and generally not be capitalized. That's why you're getting a failure on `PR / Lint / commits`. So, while amending, please make those minor adjustments to pass that lint. I know it's nitpicky, but it is what it is.
> 
> edit:
> 
> > Trying to `gh pr checkout` this and Git is using nearly 2 GB of RAM and is unresponsive. Is this normal? Any suggestions for working around?
> 
> No that isn't normal, that's very strange indeed.

I've amended and pushed, had to use `nix shell nixpkgs#nixfmt -c nixfmt ./pkgs/by-name/ma/makemkv/package.nix` since I do not have NIX_PATH set on Guix.
