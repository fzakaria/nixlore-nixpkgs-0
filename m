From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gdsfactory: 9.20.1 -> 9.32.1; python313Packages.kfactory: 2.0.0 -> 2.3.0
Date: Mon, 02 Feb 2026 11:03:33 +0000
Message-ID: <485393.c3834446240@nixpkgs.nixlore.dev>
In-Reply-To: <485393@nixpkgs.nixlore.dev>
References: <485393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485393#issuecomment-3834446240
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > As @drupol already said, if several changes **absolutely need** to happen simultaneously, then you should gather them in a single PR. If it's just a matter of order though, ask for review on the first PR (which should pass all the checks ofc) and leave the others as drafts mentioning the PRs it depends on.
> > 
> > 
> > Yes, sorry. I think I can sort it out without a single PR. This one here depends on [kfactory](https://github.com/NixOS/nixpkgs/pull/485375) which I think can be merged. I converted this one here to a draft now.
> 
> Actually no: gdsfactory depends on kfactory and vice versa. They wont pass nix review with the old versions in nixpkgs master.
> 
> Should I push a new PR with both? I would look just like this one (or the kfactory one), just in one commit.

No need to open a new PR, just use one of the existing ones. Update its title and description accordingly.
Still have both updates in their respective commits.
