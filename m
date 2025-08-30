From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [Backport release-25.05] nano: 8.4 -> 8.6; unbreak on darwin
Date: Sat, 30 Aug 2025 21:05:41 +0000
Message-ID: <438701.c3239541074@nixpkgs.nixlore.dev>
In-Reply-To: <438701@nixpkgs.nixlore.dev>
References: <438701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438701#issuecomment-3239541074
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The hardeningFlags failures look to be pre-existing (i.e. fail on Hydra), from the ones I spot-checked. But the failures of tests.devShellTools.nixos, tests.testers.lycheeLinkCheck.network, tests.testers.nixosTest-example, tests.testers.runNixOSTest-example, and tests.trivial-builders.references on aarch64-linux seem new (i.e. not currently on Hydra), as do the darwin linux-builder failures.
