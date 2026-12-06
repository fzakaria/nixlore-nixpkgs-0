From: "Remy D. Farley" <one-d-wide@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hydroxide: 0.2.32 -> 0.2.33 (migrated to Codeberg)
Date: Sun, 06 Dec 2026 15:01:27 +0000
Message-ID: <598334.patch.8ba4de1d13c4@nixpkgs.nixlore.dev>
In-Reply-To: <598334@nixpkgs.nixlore.dev>
References: <598334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598334/commits/8ba4de1d13c4d4cf1f8be0cc35a0bb58a71d4f2f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c6eedb885374f8e0ea83ee3d5118f50d0552e6c3)
---
 pkgs/by-name/hy/hydroxide/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/hy/hydroxide/package.nix b/pkgs/by-name/hy/hydroxide/package.nix
index 6612dcfb43ca..7c9365dbbfba 100644
--- a/pkgs/by-name/hy/hydroxide/package.nix
+++ b/pkgs/by-name/hy/hydroxide/package.nix
@@ -1,21 +1,21 @@
 {
   lib,
   buildGoModule,
-  fetchFromGitHub,
+  fetchFromCodeberg,
 }:
 
 buildGoModule (finalAttrs: {
   pname = "hydroxide";
-  version = "0.2.32";
+  version = "0.2.33";
 
-  src = fetchFromGitHub {
+  src = fetchFromCodeberg {
     owner = "emersion";
     repo = "hydroxide";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-3cSJkNTD5+L3VXO5I/1xo1tp9+H4/Z/tc2f8B63lGrc=";
+    sha256 = "sha256-HwnF2Q1380GldXAKMupfqC8y+rlW109cy9dQPJBFPGc=";
   };
 
-  vendorHash = "sha256-BIHvURCgqEzhl4NsVB7vBwLqMPxkM3CQgHmIcSTdOE4=";
+  vendorHash = "sha256-wLkdLcaXuE/LdoF6V2STB1Mv4nfmgIwXVH7bmOvUWNY=";
 
   doCheck = false;
 
@@ -23,7 +23,7 @@ buildGoModule (finalAttrs: {
 
   meta = {
     description = "Third-party, open-source ProtonMail bridge";
-    homepage = "https://github.com/emersion/hydroxide";
+    homepage = "https://codeberg.org/emersion/hydroxide";
     license = lib.licenses.mit;
     mainProgram = "hydroxide";
   };
