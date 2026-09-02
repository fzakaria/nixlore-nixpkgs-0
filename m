From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] noti: 3.8.0 -> 3.9.0
Date: Wed, 02 Sep 2026 23:14:26 +0000
Message-ID: <559318.patch.67e8bb5c2ab3@nixpkgs.nixlore.dev>
In-Reply-To: <559318@nixpkgs.nixlore.dev>
References: <559318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559318/commits/67e8bb5c2ab347469b3ddbb415d09efaa55135f0
X-GitHub-Login: raducu427
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noti/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noti/package.nix b/pkgs/by-name/no/noti/package.nix
index 264e5e34fbfe..58cb0be80f9c 100644
--- a/pkgs/by-name/no/noti/package.nix
+++ b/pkgs/by-name/no/noti/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "noti";
-  version = "3.8.0";
+  version = "3.9.0";
 
   src = fetchFromCodeberg {
     owner = "roble";
     repo = "noti";
     tag = finalAttrs.version;
-    hash = "sha256-FwOS4ifMiODIzKVQufLhkDYOcmXz9dAfWw+hM3rXT/Y=";
+    hash = "sha256-gC4vahFfphw2rogd98b5HdCSbB/QdCvC9JcEqhOVFUs=";
   };
 
   vendorHash = null;
