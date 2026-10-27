From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pegasus-frontend: 0-unstable-2026-10-02 -> 0-unstable-2026-10-26
Date: Tue, 27 Oct 2026 16:37:25 +0000
Message-ID: <579700.patch.13fd4448c76f@nixpkgs.nixlore.dev>
In-Reply-To: <579700@nixpkgs.nixlore.dev>
References: <579700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579700/commits/13fd4448c76fad2cd669b9e256d34ec725785275
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pegasus-frontend/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pe/pegasus-frontend/package.nix b/pkgs/by-name/pe/pegasus-frontend/package.nix
index b822644b03ec..f05c7faacd14 100644
--- a/pkgs/by-name/pe/pegasus-frontend/package.nix
+++ b/pkgs/by-name/pe/pegasus-frontend/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "pegasus-frontend";
-  version = "0-unstable-2026-10-02";
+  version = "0-unstable-2026-10-26";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -19,8 +19,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "mmatyas";
     repo = "pegasus-frontend";
-    rev = "5d58223e58f84afb31d5d14a67438841b981a6fa";
-    hash = "sha256-KfwDt8XhMRF+rnoVClHBIIXE7qG4+ItumlAI73poHLo=";
+    rev = "cf28a1b7cf20c975b171d0bf7fd68be8a3d70d21";
+    hash = "sha256-jGMQb59ApfxHdgLF7lohpFybsqgSF3u6PnNHnIxHFpE=";
     fetchSubmodules = true;
   };
 
