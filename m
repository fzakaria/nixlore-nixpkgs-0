From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rchitect: 0.5.2 -> 0.6.0
Date: Thu, 12 Nov 2026 22:51:48 +0000
Message-ID: <587413.patch.4e199dfca2f9@nixpkgs.nixlore.dev>
In-Reply-To: <587413@nixpkgs.nixlore.dev>
References: <587413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587413/commits/4e199dfca2f9167e0319ab4b3b0ea84515928979
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/rchitect/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rchitect/default.nix b/pkgs/development/python-modules/rchitect/default.nix
index f7506f20a185..e62de7f1d272 100644
--- a/pkgs/development/python-modules/rchitect/default.nix
+++ b/pkgs/development/python-modules/rchitect/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "rchitect";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "randy3k";
     repo = "rchitect";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-/p77OoEJWc7aME7itWkwZAHJW7sNEB1iAUwvbCis//U=";
+    hash = "sha256-2OpOlPo5AVpkRbVPrXeHqCm6tK3JPI+IdMULaf0O9E0=";
   };
 
   postPatch = ''
