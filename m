From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] treewide: fix homepages [7/10]
Date: Sat, 26 Sep 2026 21:56:57 +0000
Message-ID: <567134.c5850241264@nixpkgs.nixlore.dev>
In-Reply-To: <567134@nixpkgs.nixlore.dev>
References: <567134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567134#issuecomment-5850241264
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ty for doing that. The 2 lua changes for ljsyscall and cosmo are done in pkgs/development/lua-modules/generated-packages.nix which is regularly regenerated so your changes will get discarded.
Fixing those urls upstream is most likely a lost battle, ljsyscall hasn't seen an update in 5 years.
The immediate fix is to add (for cosmo) or update (ljsyscall) the overrides in pkgs/development/lua-modules/overrides.nix .
