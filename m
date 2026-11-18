From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] systemc: 3.0.2 -> 3.0.3
Date: Wed, 18 Nov 2026 04:12:05 +0000
Message-ID: <589744.patch.51f5d5115642@nixpkgs.nixlore.dev>
In-Reply-To: <589744@nixpkgs.nixlore.dev>
References: <589744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589744/commits/51f5d51156427d165fa7335ab79c9295a2c636fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/systemc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sy/systemc/package.nix b/pkgs/by-name/sy/systemc/package.nix
index cb53e6833071..908d09487e30 100644
--- a/pkgs/by-name/sy/systemc/package.nix
+++ b/pkgs/by-name/sy/systemc/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "systemc";
-  version = "3.0.2";
+  version = "3.0.3";
 
   src = fetchFromGitHub {
     owner = "accellera-official";
     repo = "systemc";
     tag = finalAttrs.version;
-    hash = "sha256-v/PcQu0m/7zyx2TtpZrLFbHtknahgVCkzcRi3lgrRGw=";
+    hash = "sha256-Q0ae/EzixbiRiqdx/yoHF+R2RLay5iN+Tta5RLas3zs=";
   };
 
   # consumers must see the SC_CPLUSPLUS the library was built with, otherwise it follows their own -std and fails to link
