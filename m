From: "Redlonghead" <Redlonghead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pakku: 1.2.1 -> 1.3.2
Date: Mon, 20 Oct 2025 02:36:46 +0000
Message-ID: <452421.c3420320230@nixpkgs.nixlore.dev>
In-Reply-To: <452421@nixpkgs.nixlore.dev>
References: <452421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/452421#issuecomment-3420320230
X-GitHub-Login: Redlonghead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [auto-update logs](https://nixpkgs-update-logs.nix-community.org/pakku/2025-10-15.log) were failing due to pkg.pname not found. That was from the subpackage I had put (mitmCache) does not exist outside of my package.nix but making nix-update to inherit mitmCache would not actually update  it so I'm now just running a script to run the pakku.mitmCache.updateScript script.
