From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mkosi-full: 25.3 -> 26
Date: Wed, 17 Dec 2025 19:41:32 +0000
Message-ID: <471775.patch.7f3f767839f2@nixpkgs.nixlore.dev>
In-Reply-To: <471775@nixpkgs.nixlore.dev>
References: <471775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471775/commits/7f3f767839f273acfd1923cdd0ca5c56c7b38275
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mk/mkosi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mk/mkosi/package.nix b/pkgs/by-name/mk/mkosi/package.nix
index d200ad81eaad..6308f5e130a0 100644
--- a/pkgs/by-name/mk/mkosi/package.nix
+++ b/pkgs/by-name/mk/mkosi/package.nix
@@ -58,7 +58,7 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "mkosi";
-  version = "25.3";
+  version = "26";
   format = "pyproject";
 
   outputs = [
