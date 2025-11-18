From: "Justin Buchanan" <justbuchanan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gvisor: 20250512.0 - 20251110.0
Date: Tue, 18 Nov 2025 02:05:17 +0000
Message-ID: <462754.patch.2654a9a26481@nixpkgs.nixlore.dev>
In-Reply-To: <462754@nixpkgs.nixlore.dev>
References: <462754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462754/commits/2654a9a26481975385da710ad6dba87999e4bbb4
X-GitHub-Login: justbuchanan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gv/gvisor/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gv/gvisor/package.nix b/pkgs/by-name/gv/gvisor/package.nix
index 33c183c9b52c..3935e87dc3bd 100644
--- a/pkgs/by-name/gv/gvisor/package.nix
+++ b/pkgs/by-name/gv/gvisor/package.nix
@@ -12,7 +12,7 @@
 
 buildGoModule {
   pname = "gvisor";
-  version = "20250512.0";
+  version = "20251110.0";
 
   # gvisor provides a synthetic go branch (https://github.com/google/gvisor/tree/go)
   # that can be used to build gvisor without bazel.
@@ -21,8 +21,8 @@ buildGoModule {
   src = fetchFromGitHub {
     owner = "google";
     repo = "gvisor";
-    rev = "2a7b5c7dece9218a44afb8c56e28f2aae8038f6b";
-    hash = "sha256-u2YMFesrtQX+eE0aKYiOr+4/khPtsH2P2EQWfvHs8nI=";
+    rev = "2617196c08506a30764bf6261b79d52797916dda";
+    hash = "sha256-qx1uCRTJVotSbTojBf/Nj8LfLdUvsnxMkPuyJjLLadM=";
   };
 
   # Replace the placeholder with the actual path to ldconfig
@@ -31,7 +31,7 @@ buildGoModule {
       --replace-fail '"/sbin/ldconfig"' '"${glibc}/bin/ldconfig"'
   '';
 
-  vendorHash = "sha256-3fKFr8viabGEwIHYxg9vjhKMVOxCjji3PDgs8wBBZzY=";
+  vendorHash = "sha256-Ey4M3NK/+AVkr7r0aA+kAfNk1yVfnDn3Izy7u74HFkE=";
 
   nativeBuildInputs = [ makeWrapper ];
 
