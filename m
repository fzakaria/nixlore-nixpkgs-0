From: "Kuanju Chen" <kuanju0919@yahoo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vpnc-scripts: unstable-2023-01-03 -> unstable-2026-06-29
Date: Wed, 01 Jul 2026 05:01:39 +0000
Message-ID: <537286.patch.7942f76eac58@nixpkgs.nixlore.dev>
In-Reply-To: <537286@nixpkgs.nixlore.dev>
References: <537286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537286/commits/7942f76eac5802be1b28471e2e6d97dd2b5350f3
X-GitHub-Login: jkc-sw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vp/vpnc-scripts/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vp/vpnc-scripts/package.nix b/pkgs/by-name/vp/vpnc-scripts/package.nix
index ef15c3834c9b..1bac471f4bd2 100644
--- a/pkgs/by-name/vp/vpnc-scripts/package.nix
+++ b/pkgs/by-name/vp/vpnc-scripts/package.nix
@@ -15,12 +15,12 @@
 
 stdenv.mkDerivation {
   pname = "vpnc-scripts";
-  version = "unstable-2023-01-03";
+  version = "unstable-2026-06-29";
 
   src = fetchgit {
     url = "https://gitlab.com/openconnect/vpnc-scripts.git";
-    rev = "22756827315bc875303190abb3756b5b1dd147ce";
-    hash = "sha256-EWrDyXg47Ur9mFutaG8+oYOCAW9AZowzwwJp3YbogIY=";
+    rev = "ce9e961bd0f6b867e1c7c35f78f6fb973f6ff101";
+    hash = "sha256-Gbu+UCw6uSXH5pGpzLx9mc8D1/tpRNwfF5h5QdEBbYE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
