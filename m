From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] ceres-solver: 2.1.0 -> 2.2.0
Date: Thu, 12 Feb 2026 00:36:49 +0000
Message-ID: <489592.patch.1112f89fa97b@nixpkgs.nixlore.dev>
In-Reply-To: <489592@nixpkgs.nixlore.dev>
References: <489592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489592/commits/1112f89fa97bdbf3b8f61cd9d025dec693b57103
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ce/ceres-solver/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ce/ceres-solver/package.nix b/pkgs/by-name/ce/ceres-solver/package.nix
index 55263889fcbc..c9051e16fb14 100644
--- a/pkgs/by-name/ce/ceres-solver/package.nix
+++ b/pkgs/by-name/ce/ceres-solver/package.nix
@@ -19,11 +19,11 @@ assert runTests -> gflags != null;
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ceres-solver";
-  version = "2.1.0";
+  version = "2.2.0";
 
   src = fetchurl {
     url = "http://ceres-solver.org/ceres-solver-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-99dO7N4K7XW/xR7EjJHQH+Fqa/FrzhmHpwcyhnAeL8Y=";
+    sha256 = "sha256-SLIwKnmG7OFyiYR3w7zW3rj7XPGbMye8SZaarUzt6C0=";
   };
 
   outputs = [
