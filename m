From: "AlexAntonik" <antonikavv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chuck: fix license
Date: Fri, 02 Oct 2026 17:55:16 +0000
Message-ID: <569528.patch.91f71617dee8@nixpkgs.nixlore.dev>
In-Reply-To: <569528@nixpkgs.nixlore.dev>
References: <569528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/569528/commits/91f71617dee849cd05a7e88fd99d23b9ea4086e8
X-GitHub-Login: AlexAntonik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: AlexAntonik <antonikavv@gmail.com>
---
 pkgs/by-name/ch/chuck/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ch/chuck/package.nix b/pkgs/by-name/ch/chuck/package.nix
index db12ce525f13..b6ab090c1975 100644
--- a/pkgs/by-name/ch/chuck/package.nix
+++ b/pkgs/by-name/ch/chuck/package.nix
@@ -56,11 +56,12 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Programming language for real-time sound synthesis and music creation";
     homepage = "http://chuck.cs.princeton.edu";
-    license = with lib.licenses; [
-      gpl2Plus
-      # or
-      mit
-    ];
+    license =
+      with lib.licenses;
+      OR [
+        gpl2Plus
+        mit
+      ];
     platforms = lib.platforms.unix;
     maintainers = [ ];
     mainProgram = "chuck";
