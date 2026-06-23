From: "VZstless" <i@vzstless.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] snmalloc: 0.7.4 -> 0.7.5
Date: Tue, 23 Jun 2026 02:12:31 +0000
Message-ID: <534441.patch.23a691c0191c@nixpkgs.nixlore.dev>
In-Reply-To: <534441@nixpkgs.nixlore.dev>
References: <534441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/534441/commits/23a691c0191cdc2eba46a30b6ea8380af8ae064b
X-GitHub-Login: VZstless
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snmalloc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/snmalloc/package.nix b/pkgs/by-name/sn/snmalloc/package.nix
index aaf7544b655b..1fc41faf3585 100644
--- a/pkgs/by-name/sn/snmalloc/package.nix
+++ b/pkgs/by-name/sn/snmalloc/package.nix
@@ -9,12 +9,12 @@
 
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "snmalloc";
-  version = "0.7.4";
+  version = "0.7.5";
   src = fetchFromGitHub {
     owner = "microsoft";
     repo = "snmalloc";
     tag = finalAttrs.version;
-    hash = "sha256-+UCqUrfvhnB4leiYCnGJ8ORfVkTaGimaErP56XCJ5PM=";
+    hash = "sha256-1wgQilYHYjmKqhUhxA0wXF+OBPRH+hDPgVGMgVxqj4Y=";
   };
 
   outputs = [
