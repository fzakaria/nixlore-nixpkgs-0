From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] httplib: 0.54.0 -> 0.54.1
Date: Tue, 08 Sep 2026 15:27:53 +0000
Message-ID: <561303.patch.a6dc1bb80818@nixpkgs.nixlore.dev>
In-Reply-To: <561303@nixpkgs.nixlore.dev>
References: <561303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561303/commits/a6dc1bb80818443210ff865f4b2abb573a578620
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ht/httplib/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ht/httplib/package.nix b/pkgs/by-name/ht/httplib/package.nix
index 7e56b93ed048..35fbfc74dd99 100644
--- a/pkgs/by-name/ht/httplib/package.nix
+++ b/pkgs/by-name/ht/httplib/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "httplib";
-  version = "0.54.0";
+  version = "0.54.1";
 
   src = fetchFromGitHub {
     owner = "yhirose";
     repo = "cpp-httplib";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-FIti+l4jaTioIgaobFUy9B6UwKFSPJDLEdMjcbCAv50=";
+    hash = "sha256-VksZtcb2K2Ne/tGFnHdV6j5MT6UfTDLmYxcjqCEKMUA=";
   };
 
   nativeBuildInputs = [
