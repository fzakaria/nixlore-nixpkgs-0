From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.22.1 -> 1.22.3
Date: Wed, 11 Nov 2026 21:35:51 +0000
Message-ID: <586915.patch.49a07f28a07a@nixpkgs.nixlore.dev>
In-Reply-To: <586915@nixpkgs.nixlore.dev>
References: <586915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586915/commits/49a07f28a07a48a67745c4399c372ffc9017154d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index 66c45b968a8f..baa18a49b7a4 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -23,11 +23,11 @@ stdenvNoCC.mkDerivation (
     sources = {
       aarch64-darwin = {
         name = "Aptakube_${finalAttrs.version}_universal.dmg";
-        hash = "sha256-I/rK8PH6rwi3er65tpmEBwUvoOrH7wU9trzxDu/KAVM=";
+        hash = "sha256-gqjB+H4eFinbQzk8eBsI6MkQz3rfYmbQRnCxvzY710A=";
       };
       x86_64-linux = {
         name = "aptakube_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-roM0MJsqazteva6/VuDXMXKfJt/f5hOBmt9T6hW1bRY=";
+        hash = "sha256-JutPrNBVCKVvYjrmaRhmpUl7Sq+5pBgYoIDWLZN2qbw=";
       };
     };
 
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "aptakube";
-    version = "1.22.1";
+    version = "1.22.3";
 
     __structuredAttrs = true;
     strictDeps = true;
