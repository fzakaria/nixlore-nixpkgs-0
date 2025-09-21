From: "eclairevoyant" <eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/network-interfaces: installs `host` instead of `bind` causing collisions when wanting to use other parts of `bind` (e.g. `dig`)
Date: Sun, 21 Sep 2025 10:23:03 +0000
Message-ID: <444898.c3315901169@nixpkgs.nixlore.dev>
In-Reply-To: <444898@nixpkgs.nixlore.dev>
References: <444898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/444898#issuecomment-3315901169
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess @nikstur was working on something similar in #432630, #429695 (reverted in #432616)?


Which I suppose leads to one possible workaround: just nuke corePackages from my end.
