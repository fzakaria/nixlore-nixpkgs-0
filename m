From: "ZeroEcks" <ZeroEcks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.asyncstdlib: 3.13.3 -> 3.14.0
Date: Sat, 21 Mar 2026 03:52:39 +0000
Message-ID: <501837.c4102176809@nixpkgs.nixlore.dev>
In-Reply-To: <501837@nixpkgs.nixlore.dev>
References: <501837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501837#issuecomment-4102176809
X-GitHub-Login: ZeroEcks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Question: Would we just add `disable = ...` to packages like `python314.deal-solver` which seem to not support it now? Should that be part of this PR? (they were effectively disabled before I removed the disable on `pythonPackages314.asyncstdlib` anyway)
