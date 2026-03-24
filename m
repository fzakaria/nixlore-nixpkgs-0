From: "xhalo32" <xhalo32@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] buildLakePackage, leanPackages: init
Date: Tue, 24 Mar 2026 10:58:28 +0000
Message-ID: <497946.c4117269992@nixpkgs.nixlore.dev>
In-Reply-To: <497946@nixpkgs.nixlore.dev>
References: <497946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497946#issuecomment-4117269992
X-GitHub-Login: xhalo32
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is true, your weak-minimax test demonstrates that building the executable is working and I totally get if this is sufficient for the nix builder. However we should consider the developer side of things too: running lake build in your weak-minimax example would not integrate lake and nix seamlessly with the current setup.

To recap: my goal is to get a local lake development environment where I can write Lean code that depends on mathlib e.g. without having to compile all of mathlib locally (even if the olean files are built and cached). This would greatly advance the use cases for the average developer working with lean to package their library with nix. It gives reproducibility and enables a development environment with better caching support than what is currently available.

Thanks for your patience @nadja-y! I'm still a bit unfamiliar with the nixpkgs-way to support a new language ecosystem.
