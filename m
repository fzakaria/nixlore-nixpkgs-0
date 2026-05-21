From: "Trent Baldwin" <trent.baldwin@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] ghidra-extensions.lightkeeper: 1.2.4 -> 1.4.0
Date: Thu, 21 May 2026 04:35:56 +0000
Message-ID: <522475.patch.5a69ae2e6c31@nixpkgs.nixlore.dev>
In-Reply-To: <522475@nixpkgs.nixlore.dev>
References: <522475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522475/commits/5a69ae2e6c31767045f5a0c08a573cfbf88ac372
X-GitHub-Login: tbaldwin-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix b/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix
index b75fb25b2620..f13efc089f66 100644
--- a/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix
+++ b/pkgs/tools/security/ghidra/extensions/lightkeeper/default.nix
@@ -5,13 +5,13 @@
 }:
 buildGhidraExtension (finalAttrs: {
   pname = "lightkeeper";
-  version = "1.2.4";
+  version = "1.4.0";
 
   src = fetchFromGitHub {
     owner = "WorksButNotTested";
     repo = "lightkeeper";
     rev = finalAttrs.version;
-    hash = "sha256-aGMWg6VQleKH/txlxpSw19QOotWZSqeW5Ve2SpWGhgA=";
+    hash = "sha256-LfRrduGLdt5NDzNGBUCBYcZChamzjtY8tMBvXitoH58=";
   };
   preConfigure = ''
     cd lightkeeper
