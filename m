From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] re-isearch: 2.20220925.4.0a-unstable-2025-11-18 -> 2.20220925.4.0a-unstable-2025-11-27
Date: Sat, 29 Nov 2025 08:08:01 +0000
Message-ID: <466185.patch.ed221f72dbd5@nixpkgs.nixlore.dev>
In-Reply-To: <466185@nixpkgs.nixlore.dev>
References: <466185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466185/commits/ed221f72dbd5cd46e3a1dc4085d0485bb4dbfebb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/re-isearch/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/re-isearch/package.nix b/pkgs/by-name/re/re-isearch/package.nix
index 9617d416b26b..df58a6e17820 100644
--- a/pkgs/by-name/re/re-isearch/package.nix
+++ b/pkgs/by-name/re/re-isearch/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation {
   pname = "re-Isearch";
-  version = "2.20220925.4.0a-unstable-2025-11-18";
+  version = "2.20220925.4.0a-unstable-2025-11-27";
 
   src = fetchFromGitHub {
     owner = "re-Isearch";
     repo = "re-Isearch";
-    rev = "70d28aef0ea767e67a949774d7910b9337ec3ca7";
-    hash = "sha256-10MXa+28sOWCDq7sKfZJqibVUOy4QS2ldc/6fsLvGQQ=";
+    rev = "e782ece4acc1f0011eaca16c099868839d903dc8";
+    hash = "sha256-PZnRikX2G815tZAnyKaQXr7+yzazjakQEXjoVMTF55Q=";
   };
 
   patches = [
