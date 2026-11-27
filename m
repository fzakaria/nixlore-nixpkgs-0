From: "randomizedcoder" <randomizedcoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trafficserver10: init at 10.2.1
Date: Fri, 27 Nov 2026 20:48:38 +0000
Message-ID: <474177.c7227861566@nixpkgs.nixlore.dev>
In-Reply-To: <474177@nixpkgs.nixlore.dev>
References: <474177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474177#issuecomment-7227861566
X-GitHub-Login: randomizedcoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging. Follow-up on riscv64: the cross-built 10.2.1 (`pkgsCross.riscv64.trafficserver10`, all 64 plugins) passes on the BPI-F3: `traffic_server --version`, the `traffic_via` check, and the same reverse-proxy smoke test (fresh cache hit, 8 × 500 requests all 200). I didn't finish a native riscv64 build of 10.2.1, because bootstrapping gcc ran out of memory on the 8 GB board.
