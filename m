From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pegasus-frontend: 0-unstable-2026-10-26 -> 0-unstable-2026-10-29
Date: Sun, 08 Nov 2026 09:55:55 +0000
Message-ID: <584885.patch.4a5bbe0dce7a@nixpkgs.nixlore.dev>
In-Reply-To: <584885@nixpkgs.nixlore.dev>
References: <584885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584885/commits/4a5bbe0dce7a032b619af5023a1e8bb5657f8610
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index f05c7faacd14..e8ca9332f030 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pegasus-frontend";
-  version = "0-unstable-2026-10-26";
+  version = "0-unstable-2026-10-29";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "cf28a1b7cf20c975b171d0bf7fd68be8a3d70d21";
-    hash = "sha256-jGMQb59ApfxHdgLF7lohpFybsqgSF3u6PnNHnIxHFpE=";
+    rev = "2a13b4f49c5c4a18d308b0cb5e7c99a2e6b8ac9b";
+    hash = "sha256-Wc73zfHWnmp1pF7PiRXYq3KbaQmojXufdmFv+d40Swc=";
     fetchSubmodules = true;
   };
 
