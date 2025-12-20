From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/50] treewide: python3Packages fix mismatched hashes
Date: Sat, 20 Dec 2025 22:21:03 +0000
Message-ID: <471221.c3678166161@nixpkgs.nixlore.dev>
In-Reply-To: <471221@nixpkgs.nixlore.dev>
References: <471221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471221#issuecomment-3678166161
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recently I did a package update (which had a mismatched hash before) [where it was suggested I should look into and patch out reliance on `.gitattributes`](https://github.com/NixOS/nixpkgs/pull/468102).

I just did a very cursory check on the list of packages you've found with hash mismatches and e.g. `sfrotz` and `projecteur` seem to also use that file (and I did also get a hash mismatch on them). Maybe it would be good to look more in-depth into the packages and figure out if things like this are in play.

My mental and computational bandwidth is currently tied up in getting `__structuredAttrs` to work on more packages, so I'm not up for any digging myself at the moment.
