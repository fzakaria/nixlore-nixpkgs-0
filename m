From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CONTRIBUTING: establish builtins prefix convention for prelude
Date: Tue, 07 Oct 2025 07:18:20 +0000
Message-ID: <449123.r3308740546@nixpkgs.nixlore.dev>
In-Reply-To: <449123@nixpkgs.nixlore.dev>
References: <449123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449123#pullrequestreview-3308740546
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We should only make the contribution guides even longer if we can't encode something as a linter rule or so (yet).

AFAICT, this has been implemented in https://github.com/nix-community/nixd/pull/721. We already have nixf-diagnose in CI now, so this is just a question of updating nixd in nixpkgs, waiting for it to reach the channel, updating the pin, running it via nixf-diagnose.

From what I can tell, this also supports auto-fix.

Thus, I think we shouldn't do any of this PR.
