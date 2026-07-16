From: "daniel-fahey" <daniel-fahey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rocq-mcp: init at 0.3.1-unstable-2026-07-21; python3Packages.pytanque: init at 0.2.2
Date: Thu, 16 Jul 2026 21:24:07 +0000
Message-ID: <542647.c4996726126@nixpkgs.nixlore.dev>
In-Reply-To: <542647@nixpkgs.nixlore.dev>
References: <542647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542647#issuecomment-4996726126
X-GitHub-Login: daniel-fahey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> rocq-mcp runs its unit suite. most test skip tho. pytanque runs its stdio tests against real pet.

That's the clincher, as https://github.com/NixOS/nixpkgs/blob/bd935092f8e223a89f316d6e15436241466c5650/pkgs/development/coq-modules/coq-lsp/default.nix doesn't include Petanque, and we don't yet have a derivation for it in Nixpkgs so we can't yet prove (pun intended) upstream's test suite passes in a Nix sandbox, and Pytanque won't have a real Petanque to drive anyway! I might give it a go myself (`Assisted-by: OpenCode:zai-coding-plan/glm-5.2`), but don't wait for me.

The LLM-driven proofs space is the cutting edge; it'd be great to get all this working together in Nix. if you've got the tokens and time, keep going, I'd suggest putting this PR into Draft mode. You can rename the PR title / force-push as you see fit if you want to work in public / not explicitly request a review, too. (Don't need to close it to supersede it like you did with #521543).
