From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] python3Packages.axisregistry: add jopejoe1 to maintainers
Date: Sun, 09 Aug 2026 15:10:02 +0000
Message-ID: <550820.patch.9f88999ebae7@nixpkgs.nixlore.dev>
In-Reply-To: <550820@nixpkgs.nixlore.dev>
References: <550820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550820/commits/9f88999ebae7f046bc4bdad38e471c4329549e1f
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/axisregistry/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/axisregistry/default.nix b/pkgs/development/python-modules/axisregistry/default.nix
index c8482d0b3e37..fb955db78325 100644
--- a/pkgs/development/python-modules/axisregistry/default.nix
+++ b/pkgs/development/python-modules/axisregistry/default.nix
@@ -44,6 +44,9 @@ buildPythonPackage rec {
     homepage = "https://github.com/googlefonts/axisregistry";
     changelog = "https://github.com/googlefonts/axisregistry/blob/v${version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ danc86 ];
+    maintainers = with lib.maintainers; [
+      danc86
+      jopejoe1
+    ];
   };
 }
