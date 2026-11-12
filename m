From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] imgpkg: 0.48.3 -> 0.49.0
Date: Thu, 12 Nov 2026 12:08:27 +0000
Message-ID: <587161.patch.b1e24ffe445b@nixpkgs.nixlore.dev>
In-Reply-To: <587161@nixpkgs.nixlore.dev>
References: <587161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587161/commits/b1e24ffe445b53cd5529ba4fc56b4c476c7b9857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/im/imgpkg/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/im/imgpkg/package.nix b/pkgs/by-name/im/imgpkg/package.nix
index 9f30f01262ca..edda791d1c1e 100644
--- a/pkgs/by-name/im/imgpkg/package.nix
+++ b/pkgs/by-name/im/imgpkg/package.nix
@@ -6,13 +6,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "imgpkg";
-  version = "0.48.3";
+  version = "0.49.0";
 
   src = fetchFromGitHub {
     owner = "carvel-dev";
     repo = "imgpkg";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-kb+yI5gtxzTZGwz9keZ+wksroaXwBjANcr+Am+O5LT4=";
+    hash = "sha256-DISjXrECT9L7wJ9blLSxOTd6azNWGySk9qL1++pCqZw=";
   };
 
   vendorHash = null;
