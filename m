From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nirimon: 2026.605.1 -> 2026.819.0
Date: Fri, 28 Aug 2026 21:32:53 +0000
Message-ID: <557519.patch.bc37ab498528@nixpkgs.nixlore.dev>
In-Reply-To: <557519@nixpkgs.nixlore.dev>
References: <557519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557519/commits/bc37ab49852827e3a326e7bafbce9d7e9a611ec4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nirimon/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/nirimon/package.nix b/pkgs/by-name/ni/nirimon/package.nix
index 43645f4ef3b3..981e4cf29927 100644
--- a/pkgs/by-name/ni/nirimon/package.nix
+++ b/pkgs/by-name/ni/nirimon/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "nirimon";
-  version = "2026.605.1";
+  version = "2026.819.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "stepbrobd";
     repo = "nirimon";
     tag = finalAttrs.version;
-    hash = "sha256-mdBl2QuvAYEltGB2kE0EJhQtWSSZ78qdpSzWKreDZUY=";
+    hash = "sha256-3fh0oNStHCOwjht+rCvJ4RTuSLqAKvjF+b8KXf89kaU=";
   };
 
-  vendorHash = "sha256-txuaYMyYYalKGQ5RIuPL/ERyDt/eMeo85aZSgx4HbZk=";
+  vendorHash = "sha256-eSKuDWtzRxwrRvBKA6z85P/+Lqf7djgqMVu3xv7ttDM=";
 
   ldflags = [
     "-s"
