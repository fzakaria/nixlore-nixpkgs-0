From: "ethancedwards8" <ethancedwards8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-update action to create package bumps
Date: Sun, 30 Aug 2026 14:27:35 +0000
Message-ID: <535351.c5469261190@nixpkgs.nixlore.dev>
In-Reply-To: <535351@nixpkgs.nixlore.dev>
References: <535351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/535351#issuecomment-5469261190
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This would be incredibly helpful. I gave up maintaining Darwin packages because keeping them up to date became too frustrating: the bot doesn't update Darwin-only packages (never worked for me at least), and only a few committers review them.

Wow this is a really good point I never considered. @r-ryantm only builds on x86 Linux machines, so Darwin only packages would never be updated because they can't be built. 
> 
> At one point, I was maintaining far too many Darwin packages, and it was always the same two or three committers merging them. The most active one even got tired of seeing my PRs (😂) and left a rather… opinionated comment, which prompted me to take a few months away from nixpkgs to spend more time with family.

I'm really sorry to hear that this happened. Thank you for the work you were doing. 

> 
> If this allows Darwin packages to stay updated with less manual intervention for simple version bumps, I'm completely in favor.

Me too! A reasonable compromise may be to gate it on Darwin only packages for now?
