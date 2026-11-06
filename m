From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] dux-calendar: 2.1.0 -> 2.1.1
Date: Fri, 06 Nov 2026 17:22:02 +0000
Message-ID: <584096.patch.23a11ba1ad98@nixpkgs.nixlore.dev>
In-Reply-To: <584096@nixpkgs.nixlore.dev>
References: <584096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584096/commits/23a11ba1ad981f8105bc904612ca353a33498b4a
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/dux-calendar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/dux-calendar/package.nix b/pkgs/by-name/du/dux-calendar/package.nix
index 2b51a26dda85..6ad7f2aba1bf 100644
--- a/pkgs/by-name/du/dux-calendar/package.nix
+++ b/pkgs/by-name/du/dux-calendar/package.nix
@@ -9,7 +9,7 @@
 
 buildGoLatestModule (finalAttrs: {
   pname = "dux-calendar";
-  version = "2.1.0";
+  version = "2.1.1";
 
   __structuredAttrs = true;
 
@@ -18,7 +18,7 @@ buildGoLatestModule (finalAttrs: {
     repo = "dux-calendar";
     tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-g7Nb3Gtz0BW3ZtACd3Y7DAC6wKF3nKaQk1raCDs+EAE=";
+    hash = "sha256-tRNu6U4Qlmm/sw0dvERTlGo634ALP2hbVww+Aiv9bl0=";
   };
 
   modRoot = "core";
