From: "wuyoli" <wuyoli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kicad: 9.0.8 -> 10.0.0
Date: Sun, 12 Apr 2026 18:06:57 +0000
Message-ID: <502580.c4232224502@nixpkgs.nixlore.dev>
In-Reply-To: <502580@nixpkgs.nixlore.dev>
References: <502580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502580#issuecomment-4232224502
X-GitHub-Login: wuyoli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this for me by manually setting the Paths in `Preferences > manage [] Libraries` to
`${KICAD10_FOOTPRINT_DIR}/../template/fp-lib-table` with Type `Table` and
`${KICAD10_SYMBOL_DIR}` with Type `KiCad`
for footprints and symbols respectively.
