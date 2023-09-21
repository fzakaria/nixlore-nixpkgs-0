From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] lib: init mergeEqualOptionBy
Date: Thu, 21 Sep 2023 10:57:25 +0000
Message-ID: <256475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256475
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows to redefine what equality means so we can for instance compare derivations by outPath.

This could be used in #223064 and #255086 to avoid needing to duplicate the code for `mergeEqualOption`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/256475
base-commit: a962df01db9bff000df83733bf6d7ef60a855057
