From: "cr0n" <cr0n@cypherpunks.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] necesse-server: 1.1.1-21292486 -> 1.2.0-22728942
Date: Thu, 16 Apr 2026 22:15:02 +0000
Message-ID: <510723.patch.f92ab68a8678@nixpkgs.nixlore.dev>
In-Reply-To: <510723@nixpkgs.nixlore.dev>
References: <510723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510723/commits/f92ab68a867848413e52df2de4d4726efbe124a1
X-GitHub-Login: AiyionPrime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 44bc59f72f7d34f0c73971b42ecfd08e529affa8)
---
 pkgs/by-name/ne/necesse-server/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/necesse-server/package.nix b/pkgs/by-name/ne/necesse-server/package.nix
index e0800c4b5fbe..73e8e1bf9b73 100644
--- a/pkgs/by-name/ne/necesse-server/package.nix
+++ b/pkgs/by-name/ne/necesse-server/package.nix
@@ -6,7 +6,7 @@
 }:
 
 let
-  version = "1.1.1-21292486";
+  version = "1.2.0-22728942";
   urlVersion = lib.replaceStrings [ "." ] [ "-" ] version;
 
 in
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation {
 
   src = fetchzip {
     url = "https://necessegame.com/content/server/${urlVersion}/necesse-server-linux64-${urlVersion}.zip";
-    hash = "sha256-KPm11k4wLRraB0u3BwOUofC6dQO2yRra+Rk6M0UKG7U=";
+    hash = "sha256-kSBql3oHG368DczSM7FkWeAZcfTrNP1x31LX7HRrgTE=";
   };
 
   # removing packaged jre since we use our own
