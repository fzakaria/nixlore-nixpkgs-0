From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vsrocq
Date: Sun, 01 Feb 2026 10:43:17 +0000
Message-ID: <478436.c3830855447@nixpkgs.nixlore.dev>
In-Reply-To: <478436@nixpkgs.nixlore.dev>
References: <478436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478436#issuecomment-3830855447
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It should even be moved to coq-modules since it isn't really a rocq-modules
> 
> Yes, but I didn't want to confuse users by making `vsrocq-language-server` disappear from `rocqPackages`. It's already confusing enough for users that we have both `coqPackages` and `rocqPackages`. And in fact, this separation is less relevant for Nix than for opam, since if you open a shell with a package that depends on Coq (e.g., nix-shell -p rocqPackages.vsrocq-language-server`), Coq is not added to your environment.

We can revisit this later, but I'm going to merge this now, since this should be useful (e.g., to #484870).
