From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noti: 3.8.0 -> 3.9.0
Date: Thu, 30 Jul 2026 12:35:04 +0000
Message-ID: <547387.patch.999e86c47fb3@nixpkgs.nixlore.dev>
In-Reply-To: <547387@nixpkgs.nixlore.dev>
References: <547387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547387/commits/999e86c47fb393389026db423257f40b07153f68
X-GitHub-Login: r-ryantm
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
