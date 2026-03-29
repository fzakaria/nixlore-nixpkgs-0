From: "al3xtjames" <al3xtjames@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lix: fix `installCheckPhase` on Darwin
Date: Sun, 29 Mar 2026 16:25:53 +0000
Message-ID: <504519.c4150495137@nixpkgs.nixlore.dev>
In-Reply-To: <504519@nixpkgs.nixlore.dev>
References: <504519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504519#issuecomment-4150495137
X-GitHub-Login: al3xtjames
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! https://gerrit.lix.systems/c/lix/+/5436 should address the nix-serve-ng failures on aarch64-darwin.

I didn't see any test failures for Lix on x86_64-darwin, so maybe it's just a timeout issue?
