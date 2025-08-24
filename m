From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: Fix Python deps, the third time
Date: Sun, 24 Aug 2025 23:26:52 +0000
Message-ID: <436516.r3149547810@nixpkgs.nixlore.dev>
In-Reply-To: <436516@nixpkgs.nixlore.dev>
References: <436516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436516#pullrequestreview-3149547810
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`qemu-user` currently does not start natively built either, giving an error like `/nix/store/qil3nqnisxb8kmpjfp3i50wgfgdbhh76-qemu-user-10.0.3/bin/qemu-aarch64: error while loading shared libraries: libz.so.1: cannot open shared object file: No such file or directory`

This fixes that, not just cross. I also built it cross and tested that it starts at least without error.

Reviewed-by: tpwrules <tpwrules@users.noreply.github.com>
