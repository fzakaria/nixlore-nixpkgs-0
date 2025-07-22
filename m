From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ci/pinned: update
Date: Tue, 22 Jul 2025 13:57:51 +0000
Message-ID: <427437.c3102861978@nixpkgs.nixlore.dev>
In-Reply-To: <427437@nixpkgs.nixlore.dev>
References: <427437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427437#issuecomment-3102861978
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't there a nix 2.30.1 with the CVE fix? Can't we just bump the nix_2_30 package and block the CI pin until that is available?

Yeah, nix 2.30 is not a problem - it's the other end of the spectrum: Nix 2.3 (there is no missing digit here). To be precise, the current minimum nix version is 2.3.18.

> Also, due to changes in nixfmt we will need to do a treewide reformat and add that commit to git-ignore-revs.

Yeah.. I opened this, because I wanted to get Nix 2.30 (*with* 0 this time) for #427434, then realized I needed to fix formatting, then also hit https://github.com/NixOS/nixpkgs/actions/runs/16444739211/job/46473653629?pr=427437 (nix formatting in docs code blocks), now trying to include "markdown-code-runner" into `treefmt`. I'm saying "Hi" from deep down a :rabbit: hole.
