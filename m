From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pick: 2.4.0 -> 2.6.0
Date: Sun, 01 Mar 2026 05:24:39 +0000
Message-ID: <495435.patch.c296319b51a4@nixpkgs.nixlore.dev>
In-Reply-To: <495435@nixpkgs.nixlore.dev>
References: <495435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495435/commits/c296319b51a41f1ce87dbf93413859b2733fe1b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pick/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pick/default.nix b/pkgs/development/python-modules/pick/default.nix
index 03baedf99a01..b7320c9ae80f 100644
--- a/pkgs/development/python-modules/pick/default.nix
+++ b/pkgs/development/python-modules/pick/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pick";
-  version = "2.4.0";
+  version = "2.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "wong2";
     repo = "pick";
     tag = "v${version}";
-    hash = "sha256-SnH37n0MCjO60IU6kUPxJkIC5vBCVGZXBhFfwvRI/tQ=";
+    hash = "sha256-/cvnDTRS3V9mk1T0zHAqdrDeRuOrnco9UF7luy687BM=";
   };
 
   build-system = [ poetry-core ];
