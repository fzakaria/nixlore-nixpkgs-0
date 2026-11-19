From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] ldc.ldcBootstrap: 1.42.0 -> 1.43.0
Date: Thu, 19 Nov 2026 10:35:22 +0000
Message-ID: <590330.patch.e9332d41cb84@nixpkgs.nixlore.dev>
In-Reply-To: <590330@nixpkgs.nixlore.dev>
References: <590330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590330/commits/e9332d41cb84c74eb2ef2363809013b4c31c819f
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ld/ldc/bootstrap.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ld/ldc/bootstrap.nix b/pkgs/by-name/ld/ldc/bootstrap.nix
index 7e2c8460f8cc..0a7a15dd4933 100644
--- a/pkgs/by-name/ld/ldc/bootstrap.nix
+++ b/pkgs/by-name/ld/ldc/bootstrap.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "ldc-bootstrap";
-  version = "1.42.0";
+  version = "1.43.0";
 
   passthru.tarballs =
     let
@@ -25,15 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     {
       "x86_64-linux" = fetchPrebuilt {
         platform = "linux-x86_64";
-        hash = "sha256-p7yclWE49VjK35yWI1L1nUHIDfbrOuP4A58lvhSmkwM=";
+        hash = "sha256-NYBdtg9H/RoWKyA12oTZa+7Dfm0eex7fYEmKkKz67c4=";
       };
       "aarch64-linux" = fetchPrebuilt {
         platform = "linux-aarch64";
-        hash = "sha256-aHcHw+IP+RBSjrLZLyepjLCWAoTeOwJua/IChKwchRE=";
+        hash = "sha256-8rJO3CVNS5lEI09kHePEs6NtV1JjnsMMsrvhIpMbIoM=";
       };
       "aarch64-darwin" = fetchPrebuilt {
         platform = "osx-arm64";
-        hash = "sha256-emjiHFMFdmp09HNsyJGnlC23hCqSJmIyCVBLyFxwE4I=";
+        hash = "sha256-XjMjSceE1OCxxGIihIA4gPidl+8e+XxrJapNawlMX+0=";
       };
     };
 
