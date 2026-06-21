From: "Thomas Butter" <tbutter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] higan: 115-unstable-2024-09-04 -> 115-unstable-2025-08-30
Date: Sun, 21 Jun 2026 16:58:08 +0000
Message-ID: <533965.patch.c69a50cd71a6@nixpkgs.nixlore.dev>
In-Reply-To: <533965@nixpkgs.nixlore.dev>
References: <533965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533965/commits/c69a50cd71a62c57a1877342c7485b7ee91baba9
X-GitHub-Login: tbutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/higan/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/higan/package.nix b/pkgs/by-name/hi/higan/package.nix
index 79523e2ded29..4728999cef20 100644
--- a/pkgs/by-name/hi/higan/package.nix
+++ b/pkgs/by-name/hi/higan/package.nix
@@ -23,13 +23,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "higan";
-  version = "115-unstable-2024-09-04";
+  version = "115-unstable-2025-08-30";
 
   src = fetchFromGitHub {
     owner = "higan-emu";
     repo = "higan";
-    rev = "a03b2e94c620eb12ab6f9936aee50e4389bee2ff";
-    hash = "sha256-VpwHjA0LufKDnGRAS906Qh3R2pVt4uUGXxsRcca9SyM=";
+    rev = "8f4df010715298455b92cfc0821ea833770a8b5a";
+    hash = "sha256-sYMVe+Sj8tR7Off+Cgl+4pndTIforXgIOMoXrAdyd9s=";
   };
 
   nativeBuildInputs = [
