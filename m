From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] envoy: unpin Go version
Date: Mon, 06 Oct 2025 14:06:44 +0000
Message-ID: <449147.patch.bf86a361fc95@nixpkgs.nixlore.dev>
In-Reply-To: <449147@nixpkgs.nixlore.dev>
References: <449147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449147/commits/bf86a361fc95cb40353960f01ae78c9c037cb108
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/en/envoy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/en/envoy/package.nix b/pkgs/by-name/en/envoy/package.nix
index 738f1b5fd606..305d5508deac 100644
--- a/pkgs/by-name/en/envoy/package.nix
+++ b/pkgs/by-name/en/envoy/package.nix
@@ -12,7 +12,7 @@
   rustPlatform,
   cmake,
   gn,
-  go_1_24,
+  go,
   openjdk11_headless,
   ninja,
   patchelf,
@@ -124,7 +124,7 @@ buildBazelPackage rec {
     cmake
     python3
     gn
-    go_1_24
+    go
     jdk
     ninja
     patchelf
