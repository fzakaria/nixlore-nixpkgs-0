From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] coqPackages.QuickChick: disable broken versions
Date: Wed, 29 Jul 2026 07:53:14 +0000
Message-ID: <547005.patch.eb037b56fd57@nixpkgs.nixlore.dev>
In-Reply-To: <547005@nixpkgs.nixlore.dev>
References: <547005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547005/commits/eb037b56fd57ffbe6e4e80b8b33aecabca590d2d
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/coq-modules/QuickChick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/coq-modules/QuickChick/default.nix b/pkgs/development/coq-modules/QuickChick/default.nix
index a3b185f54d13..5862733207f0 100644
--- a/pkgs/development/coq-modules/QuickChick/default.nix
+++ b/pkgs/development/coq-modules/QuickChick/default.nix
@@ -25,8 +25,8 @@
     lib.switch
       [ coq.coq-version mathcomp-boot.version ]
       [
-        (case (lib.versions.range "8.15" "9.1") lib.pred.true "2.1.1")
-        (case (lib.versions.range "8.13" "8.17") lib.pred.true "1.6.5")
+        (case (lib.versions.range "8.20" "9.1") lib.pred.true "2.1.1")
+        (case (lib.versions.range "8.13" "8.16") lib.pred.true "1.6.5")
         (case "8.13" lib.pred.true "1.5.0")
         (case "8.12" lib.pred.true "1.4.0")
         (case "8.11" lib.pred.true "1.3.2")
