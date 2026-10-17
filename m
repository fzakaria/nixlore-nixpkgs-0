From: "flakesonnix" <flakesonnix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Split maintainer-list.nix into name-based files
Date: Sat, 17 Oct 2026 19:41:43 +0000
Message-ID: <574424.c6239804821@nixpkgs.nixlore.dev>
In-Reply-To: <574424@nixpkgs.nixlore.dev>
References: <574424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/574424#issuecomment-6239804821
X-GitHub-Login: flakesonnix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested moving 30 maintainer entries into a by-name layout. The data remained identical, but I found no convincing speedup. Full evaluation used roughly 6-8% more CPU, although the machine was heavily loaded, so I consider these results preliminary.

I have not benchmarked a full migration yet. I would also like to compare static lazy imports and per-shard files. I found that scripts accessing the monolithic file directly would need updating.
