From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qoi: 0-unstable-2026-02-04 -> 0-unstable-2026-02-14
Date: Sat, 28 Feb 2026 11:42:20 +0000
Message-ID: <495175.patch.72dec68bdc72@nixpkgs.nixlore.dev>
In-Reply-To: <495175@nixpkgs.nixlore.dev>
References: <495175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495175/commits/72dec68bdc726b2cb090a1b5af63d5b88a520f83
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qoi/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qoi/package.nix b/pkgs/by-name/qo/qoi/package.nix
index 2bbce98bac03..a0714cfdbb91 100644
--- a/pkgs/by-name/qo/qoi/package.nix
+++ b/pkgs/by-name/qo/qoi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qoi";
-  version = "0-unstable-2026-02-04"; # no upstream version yet.
+  version = "0-unstable-2026-02-14"; # no upstream version yet.
 
   src = fetchFromGitHub {
     owner = "phoboslab";
     repo = "qoi";
-    rev = "a2f3ab61bc1f3271aad699abc47653df36162bbc";
-    hash = "sha256-NLvePFZGTWlY+fDInLqnLriUTyBfh0koHQwik917vQY=";
+    rev = "6fff9b70dd79b12f808b0acc5cb44fde9998725e";
+    hash = "sha256-pw/lflPXLVdM/Qg685/nAlGt5bQC5WU6t496z6xWHx0=";
   };
 
   patches = [
