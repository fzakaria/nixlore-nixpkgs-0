From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n64recomp: 0-unstable-2025-09-06 -> 0-unstable-2025-10-07
Date: Wed, 19 Nov 2025 00:39:15 +0000
Message-ID: <463046.patch.2e8826ca6f67@nixpkgs.nixlore.dev>
In-Reply-To: <463046@nixpkgs.nixlore.dev>
References: <463046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463046/commits/2e8826ca6f6737be4d94007d1f329c81a49e03a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/n6/n64recomp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n6/n64recomp/package.nix b/pkgs/by-name/n6/n64recomp/package.nix
index 3b80aa278803..20b547aec10c 100644
--- a/pkgs/by-name/n6/n64recomp/package.nix
+++ b/pkgs/by-name/n6/n64recomp/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "n64recomp";
-  version = "0-unstable-2025-09-06";
+  version = "0-unstable-2025-10-07";
 
   src = fetchFromGitHub {
     owner = "N64Recomp";
     repo = "N64Recomp";
-    rev = "6888c1f1df03349906acdec1a7ed3b308c86020c";
-    hash = "sha256-xIpbGtnGyK+UYBBk8/+33H/oFzZKstGCv8Q/OF04ukE=";
+    rev = "c39a9b6c7e7596bf8917778d9c15ba78e491b34d";
+    hash = "sha256-SpPUXD0zZVcWPgmZnH+5gLDc5qYgGcIhYYtfXKiVAHY=";
     fetchSubmodules = true;
   };
 
