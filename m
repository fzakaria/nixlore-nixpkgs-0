From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] q2repro: 0-unstable-2026-10-07 -> 0-unstable-2026-11-18
Date: Sun, 22 Nov 2026 23:38:00 +0000
Message-ID: <591907.patch.dfbe4671f4fd@nixpkgs.nixlore.dev>
In-Reply-To: <591907@nixpkgs.nixlore.dev>
References: <591907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591907/commits/dfbe4671f4fdb6b6e6771fb25d0c354b39cd5057
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/q2/q2repro/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/q2/q2repro/package.nix b/pkgs/by-name/q2/q2repro/package.nix
index 97f7afe54294..d9b81089fa71 100644
--- a/pkgs/by-name/q2/q2repro/package.nix
+++ b/pkgs/by-name/q2/q2repro/package.nix
@@ -32,7 +32,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "q2repro";
-  version = "0-unstable-2026-10-07";
+  version = "0-unstable-2026-11-18";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -40,14 +40,14 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "Paril";
     repo = "q2repro";
-    rev = "2f77156bc0a98e62a866043af7a3ee01a75b48af";
+    rev = "d9b759715e798cdba37200998607152480231850";
     fetchSubmodules = true;
-    hash = "sha256-x4q5c2BJaY9+2ujEdQwpWe6KmdOk6fEt4Bm7Y0l+teg=";
+    hash = "sha256-mE1N25XITm/N6d8nAaaIJ0ZaOeqFZjmaVR6df9GtzLI=";
   };
 
   # build date and rev number is displayed in the game's console
-  revCount = "4621"; # git rev-list --count ${src.rev}
-  env.SOURCE_DATE_EPOCH = "1791403645"; # git show -s --format=%ct ${src.rev}
+  revCount = "4627"; # git rev-list --count ${src.rev}
+  env.SOURCE_DATE_EPOCH = "1795036704"; # git show -s --format=%ct ${src.rev}
 
   nativeBuildInputs = [
     meson
