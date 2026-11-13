From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytango: 10.3.1 -> 10.3.2
Date: Fri, 13 Nov 2026 23:19:03 +0000
Message-ID: <587886.patch.86678a25ab19@nixpkgs.nixlore.dev>
In-Reply-To: <587886@nixpkgs.nixlore.dev>
References: <587886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587886/commits/86678a25ab1985de37994a630841357674935d51
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pytango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytango/default.nix b/pkgs/development/python-modules/pytango/default.nix
index 72f59ebd6e6c..422e5c71f018 100644
--- a/pkgs/development/python-modules/pytango/default.nix
+++ b/pkgs/development/python-modules/pytango/default.nix
@@ -26,12 +26,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytango";
-  version = "10.3.1";
+  version = "10.3.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-uFEJFeT4WbK5d1sjZBqy4tVpM8niDYnxMj7g1Vw88Ec=";
+    hash = "sha256-hKteM3DTJfQRt8bt+N566A2zsXA7wpE7GSipkhIJShM=";
   };
 
   dontUseCmakeConfigure = true;
