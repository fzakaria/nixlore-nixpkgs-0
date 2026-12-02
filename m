From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] util-linux: fix invalid pointer conversion errors on Clang 23
Date: Wed, 02 Dec 2026 22:54:23 +0000
Message-ID: <592795.r6160486198@nixpkgs.nixlore.dev>
In-Reply-To: <592795@nixpkgs.nixlore.dev>
References: <592795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592795#pullrequestreview-6160486198
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

looks good to me. reviewed the diff as well as the diff of diffs between here and upstream, and the patches look good. also built minimal (`util-linuxMinimal`) for x86_64-linux and aarch64-darwin on master with this change, and full (`util-linux`) on x86_64-linux with this change. hydra built full on aarch64-darwin with this change on top of llvm 23 too, and it seems to be fine there. thanks!

Reviewed-by: whispersofthedawn <whispersofthedawn@users.noreply.github.com>
