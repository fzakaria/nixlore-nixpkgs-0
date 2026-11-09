From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild-ng: pass `--no-check-sigs` when copying over `ssh-ng`
Date: Mon, 09 Nov 2026 19:27:53 +0000
Message-ID: <574160.c6749337281@nixpkgs.nixlore.dev>
In-Reply-To: <574160@nixpkgs.nixlore.dev>
References: <574160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574160#issuecomment-6749337281
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's not a new flag but I am genuinely surprised this can even work out. As we said, nixos-rebuild _do not_ sign things today, therefore, OP would have to use substitution only (signed paths by construction) _OR_ build on the target only.
> 
> You would be surprised by the amount of ways `nixos-rebuild-ng` is abused, that is why I am wary of adding this blindly.

Well, I get the idea.

> > Could we make it a constant thing and have a NixOS module flag to let people opt-in otherwise it becomes a bit annoying and defeating to pass an extra flag all the time IMO?
> 
> I would much prefer it to be something similar to `NIX_SSHOPTS` to be honest, I can imagine other uses for adding extra flags for `nix copy`. You can pass this at the module level for example.

This makes the UX not super great for the people I'm doing the work on the behalf of. In that case, I'd rather wait post branchoff.
