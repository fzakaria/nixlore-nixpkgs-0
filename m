From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] build-support/php: do not install .bat files, even on WSL
Date: Mon, 08 Dec 2025 22:28:06 +0000
Message-ID: <468779.c3629269291@nixpkgs.nixlore.dev>
In-Reply-To: <468779@nixpkgs.nixlore.dev>
References: <468779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468779#issuecomment-3629269291
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just re-arranged the commits: I had put the docs with the treewide instead of the commit that actually made the change.

I should also note that the change isn't breaking if you (along with whoever sets vendorHash) don't use Windows/WSL. So it seems (given that I only had to change a couple of hashes) most users won't be affected.
