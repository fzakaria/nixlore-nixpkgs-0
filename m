From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/lix: init
Date: Tue, 09 Dec 2025 17:43:58 +0000
Message-ID: <469067.c3633485258@nixpkgs.nixlore.dev>
In-Reply-To: <469067@nixpkgs.nixlore.dev>
References: <469067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469067#issuecomment-3633485258
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the "rebuild of all NixOS tests" is not going to work. Basic functionality has been tested both on `nix.passthru.tests` and `lix.passthru.tests` (which should include installation and some basic usage) without changes (`nix.passthru.tests.nixi686` fails on the base already, in fact it is the same derivation) and my own system (although that has a very strict Lix overlay, which could theoretically mask some issues).
