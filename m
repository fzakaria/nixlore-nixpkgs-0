From: "LorenzBischof" <1837725+LorenzBischof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pycoin: disable test requiring network
Date: Wed, 25 Nov 2026 21:25:07 +0000
Message-ID: <593293.patch.688a1e519e0f@nixpkgs.nixlore.dev>
In-Reply-To: <593293@nixpkgs.nixlore.dev>
References: <593293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593293/commits/688a1e519e0f304e28dacc307c1f05efc372b314
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
(cherry picked from commit a4945655e9305eb2395051cbf28c418753e19a47)
---
 pkgs/development/python-modules/pycoin/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/pycoin/default.nix b/pkgs/development/python-modules/pycoin/default.nix
index fc5fd66794e6..39c813ec3a6c 100644
--- a/pkgs/development/python-modules/pycoin/default.nix
+++ b/pkgs/development/python-modules/pycoin/default.nix
@@ -31,6 +31,7 @@ buildPythonPackage rec {
     "ServicesTest"
     "test_tx_pay_to_opcode_list_txt"
     "test_tx_fetch_unspent"
+    "test_tx_ignored_locktime_txt"
     "test_tx_with_gpg"
   ];
 
