From: "Ryan Omasta" <git@ryand.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] shadps4-qtlauncher: 0-unstable-2026-08-08 -> 0-unstable-2026-08-18
Date: Mon, 17 Aug 2026 05:12:30 +0000
Message-ID: <553525.patch.e36d64aa57ba@nixpkgs.nixlore.dev>
In-Reply-To: <553525@nixpkgs.nixlore.dev>
References: <553525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553525/commits/e36d64aa57baa27934929310b3153b3e767d26be
X-GitHub-Login: ryand56
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7253623883a0d391a4f382ec4e2699125d2e2359)
---
 pkgs/by-name/sh/shadps4-qtlauncher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
index ffce5fba7fb1..1e85e03905de 100644
--- a/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
+++ b/pkgs/by-name/sh/shadps4-qtlauncher/package.nix
@@ -17,13 +17,13 @@
 }:
 clangStdenv.mkDerivation (finalAttrs: {
   pname = "shadps4-qtlauncher";
-  version = "0-unstable-2026-08-08";
+  version = "0-unstable-2026-08-18";
 
   src = fetchFromGitHub {
     owner = "shadps4-emu";
     repo = "shadps4-qtlauncher";
-    rev = "a12b988ef35d98f2222a614c05498b27fef87121";
-    hash = "sha256-ux9iXNV5QiBCyLCyDYTN1WtO+DyMlXrr+8xWX/4TmD4=";
+    rev = "a30486c3e0a17460c44cf1caf15559c6f3331e57";
+    hash = "sha256-uVTy+0JvJUREY0qt+hkggSjyN1swGdG9aAYQvWNiNs4=";
 
     postCheckout = ''
       git -C "$out" rev-parse --short=8 HEAD > $out/COMMIT
