From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pyca: run tests, minor fixups
Date: Fri, 31 Jul 2026 05:25:10 +0000
Message-ID: <543086.c5139586166@nixpkgs.nixlore.dev>
In-Reply-To: <543086@nixpkgs.nixlore.dev>
References: <543086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543086#issuecomment-5139586166
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see any available update nor unmerged PR that fixes the sqlalchemy issue at https://github.com/opencast/pyCA.
> 
> A brief `rg '\bpyca\b'` in nixpkgs reveals no dependants, and a [github search](https://github.com/search?type=code&q=-repo%253Anixos%252Fnixpkgs+lang%253Anix+-is%253Afork+%252F%5Cbpyca%5Cb%252F) reveals no downstream users of pkgs.pyca.
> 
> Dropping a package typically involves removing the package from nixpkgs and adding a `throw` entry in `pkgs/top-level/aliases.nix` in its place. Should we go ahead and drop this? If yes, do you want the honors or should I?

Thanks for the info. I will make a PR doing this.
