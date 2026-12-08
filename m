From: "TornaxO7" <tornax@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/crowdsec: remove big file
Date: Tue, 08 Dec 2026 19:26:43 +0000
Message-ID: <599544.patch.53517721e86f@nixpkgs.nixlore.dev>
In-Reply-To: <599544@nixpkgs.nixlore.dev>
References: <599544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599544/commits/53517721e86fb9dab96934a38e52badac5e5b6ef
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit a01168fba5ff5fafbecdda7563746f4cf684a7e9)
---
 nixos/tests/crowdsec/data/hub/.index.json | 39785 --------------------
 nixos/tests/crowdsec/data/hub/README.md   |     7 -
 nixos/tests/crowdsec/full.nix             |    23 +-
 nixos/tests/crowdsec/simple.nix           |    21 +-
 4 files changed, 39 insertions(+), 39797 deletions(-)
 delete mode 100644 nixos/tests/crowdsec/data/hub/.index.json
 delete mode 100644 nixos/tests/crowdsec/data/hub/README.md

[nixlore: this patch is 3683704 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/nixos/tests/crowdsec/data/hub/.index.json b/nixos/tests/crowdsec/data/hub/.index.json
diff --git a/nixos/tests/crowdsec/data/hub/README.md b/nixos/tests/crowdsec/data/hub/README.md
diff --git a/nixos/tests/crowdsec/full.nix b/nixos/tests/crowdsec/full.nix
diff --git a/nixos/tests/crowdsec/simple.nix b/nixos/tests/crowdsec/simple.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/53517721e86fb9dab96934a38e52badac5e5b6ef.patch
