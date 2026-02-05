From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] descent3-unwrapped: 1.5.0-beta-unstable-2026-11-10 -> 1.5.0-beta-unstable-2026-11-24
Date: Thu, 05 Feb 2026 16:51:27 +0000
Message-ID: <487343.patch.19b98a9aee53@nixpkgs.nixlore.dev>
In-Reply-To: <487343@nixpkgs.nixlore.dev>
References: <487343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487343/commits/19b98a9aee53e1cca8f235b5ccaa75d61a85c253
X-GitHub-Login: wentasah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent3-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/descent3-unwrapped/package.nix b/pkgs/by-name/de/descent3-unwrapped/package.nix
index 08a586a25785..ad11a5b9b9e2 100644
--- a/pkgs/by-name/de/descent3-unwrapped/package.nix
+++ b/pkgs/by-name/de/descent3-unwrapped/package.nix
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
   # the wrapped version of Descent 3. Once there’s a stable version of Descent
   # 3 that supports the -additionaldir command-line option, we can stop using
   # an unstable version of Descent 3.
-  version = "1.5.0-beta-unstable-2026-11-10";
+  version = "1.5.0-beta-unstable-2026-11-24";
   src = fetchFromGitHub {
     owner = "DescentDevelopers";
     repo = "Descent3";
-    rev = "de4bebf5f2d2523261956d0f28603e426eb88c63";
+    rev = "f5ba8c2379dbf955a4d1578a4988e2253221af5e";
     leaveDotGit = true;
     # Descent 3 is supposed to display its Git commit hash in the bottom right
     # corner of the main menu. That feature only works if either the .git
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       git rev-parse --verify HEAD | tr --delete '\n' > git-hash.txt
       rm -r .git
     '';
-    hash = "sha256-SJQDfAgEqECT1byLOBQtfPW2zpPATBgWLEt/i/qdMLg=";
+    hash = "sha256-kJbBRxE3aShXohn7MPQmLBiD4ucqh2aLqPeYN/XE/zQ=";
   };
 
   hardeningDisable = [ "format" ];
