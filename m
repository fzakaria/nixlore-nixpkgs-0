From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writeTextFile: enable strictDeps, enable structuredAttrs
Date: Thu, 20 Aug 2026 23:46:38 +0000
Message-ID: <553372.c5363421343@nixpkgs.nixlore.dev>
In-Reply-To: <553372@nixpkgs.nixlore.dev>
References: <553372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553372#issuecomment-5363421343
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I asked claude-code:claude-sonnet-5 to search for derivations that touches `writeTextFile`'s `checkPhase` or `writeShellApplication`'s `preCheck` or `postCheck`, and it suggests that the only package satisfying the constraints is `canon-cups-ufr2`.

From eyeball, `canon-cups-ufr2`'s `checkPhase` isn't affected by `__structuredAttrs = true`, so this PR should be alright.
