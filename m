From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] descent3-unwrapped: 1.5.0-beta-unstable-2026-09-16 -> 1.5.0-beta-unstable-2026-11-10
Date: Sat, 31 Oct 2026 14:00:52 +0000
Message-ID: <581416.patch.9cd3aba82870@nixpkgs.nixlore.dev>
In-Reply-To: <581416@nixpkgs.nixlore.dev>
References: <581416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581416/commits/9cd3aba82870a5d25e9c6d10fcdd1d65b68e478f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/descent3-unwrapped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/de/descent3-unwrapped/package.nix b/pkgs/by-name/de/descent3-unwrapped/package.nix
index 992606c3a7ef..08a586a25785 100644
--- a/pkgs/by-name/de/descent3-unwrapped/package.nix
+++ b/pkgs/by-name/de/descent3-unwrapped/package.nix
@@ -20,11 +20,11 @@ stdenv.mkDerivation rec {
   # the wrapped version of Descent 3. Once there’s a stable version of Descent
   # 3 that supports the -additionaldir command-line option, we can stop using
   # an unstable version of Descent 3.
-  version = "1.5.0-beta-unstable-2026-09-16";
+  version = "1.5.0-beta-unstable-2026-11-10";
   src = fetchFromGitHub {
     owner = "DescentDevelopers";
     repo = "Descent3";
-    rev = "a3e82bc292dab95afd2bf3dc0988c065e041b3ef";
+    rev = "de4bebf5f2d2523261956d0f28603e426eb88c63";
     leaveDotGit = true;
     # Descent 3 is supposed to display its Git commit hash in the bottom right
     # corner of the main menu. That feature only works if either the .git
@@ -50,7 +50,7 @@ stdenv.mkDerivation rec {
       git rev-parse --verify HEAD | tr --delete '\n' > git-hash.txt
       rm -r .git
     '';
-    hash = "sha256-yS2tjVNtUEbsMbdt21TK7VqN3rm66BxNxI/GNcAHCIA=";
+    hash = "sha256-SJQDfAgEqECT1byLOBQtfPW2zpPATBgWLEt/i/qdMLg=";
   };
 
   hardeningDisable = [ "format" ];
