From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update vsrocq
Date: Wed, 14 Jan 2026 10:16:56 +0000
Message-ID: <478436.c3748806894@nixpkgs.nixlore.dev>
In-Reply-To: <478436@nixpkgs.nixlore.dev>
References: <478436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478436#issuecomment-3748806894
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe add a comment there reminding it, to avoid this to happen again?

Comment added.

> It should even be moved to coq-modules since it isn't really a rocq-modules

Yes, but I didn't want to confuse users by making `vsrocq-language-server` disappear from `rocqPackages`. It's already confusing enough for users that we have both `coqPackages` and `rocqPackages`. And in fact, this separation is less relevant for Nix than for opam, since if you open a shell with a package that depends on Coq (e.g., nix-shell -p rocqPackages.vsrocq-language-server`), Coq is not added to your environment.
