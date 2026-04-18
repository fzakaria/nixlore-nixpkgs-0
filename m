From: "nadja-y" <nadja-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: leanPackages.mathlib
Date: Sat, 18 Apr 2026 15:44:15 +0000
Message-ID: <510957.c4274025769@nixpkgs.nixlore.dev>
In-Reply-To: <510957@nixpkgs.nixlore.dev>
References: <510957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510957#issuecomment-4274025769
X-GitHub-Login: nadja-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripping the IR directory (generated `.c` files) saves a few gigabytes but mathlib still exceeds the 4 GiB Hydra limit. I'll disable Hydra builds for mathlib on the next bump.
