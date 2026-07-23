From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gflags: 2.3.0 -> 2.3.1
Date: Thu, 23 Jul 2026 00:54:51 +0000
Message-ID: <544732.patch.4450a66244d3@nixpkgs.nixlore.dev>
In-Reply-To: <544732@nixpkgs.nixlore.dev>
References: <544732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544732/commits/4450a66244d36eb3b6f03a7a3951b013788c6dad
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gf/gflags/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gf/gflags/package.nix b/pkgs/by-name/gf/gflags/package.nix
index 6fa9a27b5ccb..0f56fbc821c8 100644
--- a/pkgs/by-name/gf/gflags/package.nix
+++ b/pkgs/by-name/gf/gflags/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gflags";
-  version = "2.3.0";
+  version = "2.3.1";
 
   src = fetchFromGitHub {
     owner = "gflags";
     repo = "gflags";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sud3c6XH24YA6vzGQ7LhSoiKycan5JYehC5l2gH6DEo=";
+    hash = "sha256-haLm7T0ZrXLuGMYEszhKkBJEMV9SUjos5X7vXlHd0uU=";
   };
 
   nativeBuildInputs = [ cmake ];
