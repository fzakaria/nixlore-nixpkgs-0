From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cfspeedtest: 2.3.0 -> 2.3.1
Date: Wed, 09 Dec 2026 21:11:54 +0000
Message-ID: <600024.patch.1b487f79bf87@nixpkgs.nixlore.dev>
In-Reply-To: <600024@nixpkgs.nixlore.dev>
References: <600024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600024/commits/1b487f79bf8711771e287f94b0f17d20e0d3b2ac
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cf/cfspeedtest/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cf/cfspeedtest/package.nix b/pkgs/by-name/cf/cfspeedtest/package.nix
index 648d348c28bd..2ba0f5c9b8d6 100644
--- a/pkgs/by-name/cf/cfspeedtest/package.nix
+++ b/pkgs/by-name/cf/cfspeedtest/package.nix
@@ -11,7 +11,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cfspeedtest";
-  version = "2.3.0";
+  version = "2.3.1";
 
   __structuredAttrs = true;
   __darwinAllowLocalNetworking = true;
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "code-inflation";
     repo = "cfspeedtest";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ut3o5vSd4kiEQ2ymFEHj3SNmHKJTpbm0Dzh9XFCeOP8=";
+    hash = "sha256-IN/f2WY1TwyS601LE6fZccCOIvBthSsTStv/qr8E7/Y=";
   };
 
-  cargoHash = "sha256-Rxp0JS6Y8XqSp0dQBzK8KOgIwQm0+TbofInnU2uzpVk=";
+  cargoHash = "sha256-HUhAS183cWb33Pf4LJrpQ2BLyk3+03FSYTgBlTOaQ6E=";
 
   buildInputs = [ aws-lc ];
 
