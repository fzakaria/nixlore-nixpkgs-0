From: "tuxy" <lastpass7565@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] xenia-canary: 0-unstable-2025-07-07 -> 0-unstable-2025-07-21
Date: Mon, 21 Jul 2025 12:16:36 +0000
Message-ID: <427125.patch.aaac3e00f490@nixpkgs.nixlore.dev>
In-Reply-To: <427125@nixpkgs.nixlore.dev>
References: <427125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427125/commits/aaac3e00f490d006c8d8192b0a85978c3d816ecb
X-GitHub-Login: tuxy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xe/xenia-canary/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/xe/xenia-canary/package.nix b/pkgs/by-name/xe/xenia-canary/package.nix
index 0aaa5a9cb18f..0f4c3ae8b5a9 100644
--- a/pkgs/by-name/xe/xenia-canary/package.nix
+++ b/pkgs/by-name/xe/xenia-canary/package.nix
@@ -19,14 +19,14 @@
 }:
 llvmPackages_20.stdenv.mkDerivation {
   pname = "xenia-canary";
-  version = "0-unstable-2025-07-07";
+  version = "0-unstable-2025-07-21";
 
   src = fetchFromGitHub {
     owner = "xenia-canary";
     repo = "xenia-canary";
     fetchSubmodules = true;
-    rev = "0aeac841b8354806f1c455402edb0815dfe9729e";
-    hash = "sha256-KgFwQSXj5s5WuFboFyKqQRHrzH3ENatqWp0WeHEJgRg=";
+    rev = "01d46c20ff0efd44b6e7f5fb8e73c774e608d5e0";
+    hash = "sha256-EzqOUhT+eCqE6O03fxm8FkJr/iypt+5hg74dKKEF02Y=";
   };
 
   dontConfigure = true;
