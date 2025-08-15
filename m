From: "gignsky" <gignsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-25.05] carapace: 1.3.3 -> 1.4.1
Date: Fri, 15 Aug 2025 09:21:28 +0000
Message-ID: <433904.c3191062471@nixpkgs.nixlore.dev>
In-Reply-To: <433904@nixpkgs.nixlore.dev>
References: <433904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433904#issuecomment-3191062471
X-GitHub-Login: gignsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The proposal specifically mentions that carapace v1.4.1 has an update to make carapace compatible with nushell v0.105, as seen [here](https://github.com/NixOS/nixpkgs/issues/431446#issue-3296511809):
> 
> > Since carapace v1.3.3 is not compatible with 25.05's nushell version (0.104) I elected to also update nushell in the backport.
> 
> You may notice in the very issue you linked it was stated that carapace v1.4.1 is backwards compatible with the version of nushell available in stable (v0.104.1). We discussed and agreed upon the minimal disruption approach of solely updating carapace, given that nushell does not need to follow suit.
> 
> > I hope that I've adequately answered your inquires, what else can I do to make sure that there isn't any undue risk with this package update and backport?
> 
> The following packages have nushell integrations (according to home-manager) that need to be verified as working: eza, mise, yazi, atuin, broot, direnv, zoxide, thefuck, keychain, starship, oh-my-posh, pay-respects, nix-your-shell (also carapace, but that has already been tested here).
> 
> The second simplest way to do that would be to update them all to versions known to be compatible with 0.106. The real simplest way to do that is not to prematurely update nushell.

I made a logical error when testing based off the information in the issue, I thought I had, but neglected to test for simply updating carapace without nushell. 

Allow me a moment to retest and recompile, presuming everything works I will force push an update to the branch that removes the nushell backport.
