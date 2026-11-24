From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aptakube: 1.22.3 -> 1.23.0
Date: Tue, 24 Nov 2026 07:20:12 +0000
Message-ID: <592456.patch.9c883d873b4f@nixpkgs.nixlore.dev>
In-Reply-To: <592456@nixpkgs.nixlore.dev>
References: <592456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592456/commits/9c883d873b4fc8fabbcdc2c098f5f5722571865b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/aptakube/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ap/aptakube/package.nix b/pkgs/by-name/ap/aptakube/package.nix
index baa18a49b7a4..56f58749a04e 100644
--- a/pkgs/by-name/ap/aptakube/package.nix
+++ b/pkgs/by-name/ap/aptakube/package.nix
@@ -23,11 +23,11 @@ stdenvNoCC.mkDerivation (
     sources = {
       aarch64-darwin = {
         name = "Aptakube_${finalAttrs.version}_universal.dmg";
-        hash = "sha256-gqjB+H4eFinbQzk8eBsI6MkQz3rfYmbQRnCxvzY710A=";
+        hash = "sha256-rlQehd722iXHiHD7lKz+4+BoXbo433/dcxNuVfLB+sw=";
       };
       x86_64-linux = {
         name = "aptakube_${finalAttrs.version}_amd64.deb";
-        hash = "sha256-JutPrNBVCKVvYjrmaRhmpUl7Sq+5pBgYoIDWLZN2qbw=";
+        hash = "sha256-p/XK89f97KUM6ubIpEoHXwv6mWmK6rUcGuxPNJ7YWRc=";
       };
     };
 
@@ -42,7 +42,7 @@ stdenvNoCC.mkDerivation (
   in
   {
     pname = "aptakube";
-    version = "1.22.3";
+    version = "1.23.0";
 
     __structuredAttrs = true;
     strictDeps = true;
