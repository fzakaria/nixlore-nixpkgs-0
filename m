From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gendef: 11.0.1 -> 14.0.0
Date: Sun, 29 Mar 2026 12:38:02 +0000
Message-ID: <504676.patch.9549a995a354@nixpkgs.nixlore.dev>
In-Reply-To: <504676@nixpkgs.nixlore.dev>
References: <504676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504676/commits/9549a995a354011a407ce9762f7ef9674ae490af
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ge/gendef/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ge/gendef/package.nix b/pkgs/by-name/ge/gendef/package.nix
index 93144d850708..0c1a0f70ce92 100644
--- a/pkgs/by-name/ge/gendef/package.nix
+++ b/pkgs/by-name/ge/gendef/package.nix
@@ -6,12 +6,12 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "gendef";
-  version = "11.0.1";
+  version = "14.0.0";
 
   src = fetchgit {
     url = "https://git.code.sf.net/p/mingw-w64/mingw-w64.git";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-0vbAHSN+uwxoXXZtbuycP67PxjcB8Ftxd/Oij1gqE3Y=";
+    hash = "sha256-ZhbY/RvTBI8ELSe0D7uzWi13sspgNZhdYg4LLK0JRng=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/mingw-w64-tools/gendef";
