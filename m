From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] python3Packages.gflanguages: add jopejoe1 as maintainer
Date: Sun, 09 Aug 2026 15:10:03 +0000
Message-ID: <550820.patch.5a2f14e6197f@nixpkgs.nixlore.dev>
In-Reply-To: <550820@nixpkgs.nixlore.dev>
References: <550820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550820/commits/5a2f14e6197f511c625510a57da5b9cf0b15c2d0
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gflanguages/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/gflanguages/default.nix b/pkgs/development/python-modules/gflanguages/default.nix
index c8f66c3aa8b5..0072dc6945f3 100644
--- a/pkgs/development/python-modules/gflanguages/default.nix
+++ b/pkgs/development/python-modules/gflanguages/default.nix
@@ -61,6 +61,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/googlefonts/lang";
     changelog = "https://github.com/googlefonts/lang/releases/tag/v${version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danc86 ];
+    maintainers = with lib.maintainers; [
+      danc86
+      jopejoe1
+    ];
   };
 }
