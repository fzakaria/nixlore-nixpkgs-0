From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers/scripts/haskell: Fix relative imports to work with nix and lix
Date: Sun, 01 Nov 2026 11:51:55 +0000
Message-ID: <581707.c6557552810@nixpkgs.nixlore.dev>
In-Reply-To: <581707@nixpkgs.nixlore.dev>
References: <581707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581707#issuecomment-6557552810
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Or maybe... `allowBroken` just doesn't allow `meta.problems.broken`? There possibly is just a new nixpkgs option that we ought to use instead...

Seems like there is `config.problems` indeed, but I did not look further into that. We might just need to change `allowBroken` to that instead.
