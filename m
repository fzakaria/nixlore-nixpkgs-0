From: "leana8959" <leana8959@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.command-not-found: init
Date: Tue, 13 Oct 2026 07:28:58 +0000
Message-ID: <512785.c6140573059@nixpkgs.nixlore.dev>
In-Reply-To: <512785@nixpkgs.nixlore.dev>
References: <512785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/512785#issuecomment-6140573059
X-GitHub-Login: leana8959
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For now, I think a good solution to that problem would be to add the test to passthru.tests of the package definition in the NixOS module, if only purely for discoverability. At least speaking from my own experience, I usually discover that a package definition has passthru.tests by noticing their definition in the derivation. And after all, the NixOS module is also where changes would happen that are most likely to influence whether the NixOS test fails or not.

I agree, but command-not-found is not a package, and I'm not sure where to move it to.
