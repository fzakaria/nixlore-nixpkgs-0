From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minilibx: 0-unstable-2026-05-15 -> 0-unstable-2026-06-20
Date: Tue, 23 Jun 2026 18:52:38 +0000
Message-ID: <534696.patch.34eb978e9704@nixpkgs.nixlore.dev>
In-Reply-To: <534696@nixpkgs.nixlore.dev>
References: <534696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534696/commits/34eb978e97046e7de070d652c6166165741dca53
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minilibx/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/minilibx/package.nix b/pkgs/by-name/mi/minilibx/package.nix
index 99df735260a0..e275fccaec4b 100644
--- a/pkgs/by-name/mi/minilibx/package.nix
+++ b/pkgs/by-name/mi/minilibx/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation {
   pname = "minilibx";
-  version = "0-unstable-2026-05-15";
+  version = "0-unstable-2026-06-20";
 
   src = fetchFromGitHub {
     owner = "42Paris";
     repo = "minilibx-linux";
-    rev = "b8de9b411818f2e56dd2f4f23c5aa9bffc18a612";
-    hash = "sha256-LTZeVxa4NdGOai/GIrhPbWwXO7Vj7ct/gexeC81IvDw=";
+    rev = "f07d00f07c5c652223f505b526f84dab73cf2598";
+    hash = "sha256-DPQ+hc4yJ7nh9UTJg+ustE+Gp+YM05RzsqiKdWQevkQ=";
   };
 
   outputs = [
