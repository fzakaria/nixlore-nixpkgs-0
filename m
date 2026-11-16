From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sniproxy: 0.25.0 -> 0.26.0
Date: Mon, 16 Nov 2026 19:47:00 +0000
Message-ID: <589146.patch.7c1601288168@nixpkgs.nixlore.dev>
In-Reply-To: <589146@nixpkgs.nixlore.dev>
References: <589146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589146/commits/7c160128816888508d6a2bf82d4127dd82ecc24c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/sniproxy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sn/sniproxy/package.nix b/pkgs/by-name/sn/sniproxy/package.nix
index 2129daf98dca..ce9f5398da74 100644
--- a/pkgs/by-name/sn/sniproxy/package.nix
+++ b/pkgs/by-name/sn/sniproxy/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sniproxy";
-  version = "0.25.0";
+  version = "0.26.0";
 
   # Upstream dlundquist/sniproxy stopped releasing at 0.7.0.
   # That version is vulnerable CVE-2026-119760.
@@ -26,7 +26,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "renaudallard";
     repo = "sniproxy";
     tag = finalAttrs.version;
-    hash = "sha256-1QmhRnVqwJ0a6n6unWF8z4vgDYwMPBMacKXSS+a9yXY=";
+    hash = "sha256-Ze4TuWU7u6EkuW4CxTpxm1IsND4aEZh7sztu7hnLvwk=";
   };
 
   nativeBuildInputs = [
