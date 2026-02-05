From: "Daniel Hwang" <whadmia@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] gopodder: 1.4.4 -> 1.4.5
Date: Thu, 05 Feb 2026 16:52:02 +0000
Message-ID: <487343.patch.cdf2a22ff4bf@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/cdf2a22ff4bf6d9e444a72468e58d02d5b2a19b1
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gopodder/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/go/gopodder/package.nix b/pkgs/by-name/go/gopodder/package.nix
index 7640ecf353e0..56e1e5442a4b 100644
--- a/pkgs/by-name/go/gopodder/package.nix
+++ b/pkgs/by-name/go/gopodder/package.nix
@@ -8,17 +8,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "gopodder";
-  version = "1.4.4";
+  version = "1.4.5";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "cbrgm";
     repo = "gopodder";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Yu9cbUoorRUnerUKH6ShYMw2RAXdluucJk8uyWIx2FA=";
+    hash = "sha256-MCC1jehLvh1Vy9VwM/Qc7KbW7XPZLQwobYfuII0zuYU=";
   };
 
-  vendorHash = "sha256-3hhXSwnS+NaonupkVuCy9uVUTnYBEXHpinWnYNF0UxI=";
+  vendorHash = "sha256-I4setuCnEKSiyN2uObyHGeHU5YQfOJWWOQe7KifXypQ=";
 
   dontPatchELF = true;
 
