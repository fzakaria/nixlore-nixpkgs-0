From: "John Titor" <50095635+JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] scx: update homepage link
Date: Sun, 19 Oct 2025 13:38:01 +0000
Message-ID: <453541.patch.cac05349d427@nixpkgs.nixlore.dev>
In-Reply-To: <453541@nixpkgs.nixlore.dev>
References: <453541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453541/commits/cac05349d4275cd1e4235ab8e21c2dc23323699b
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/scx/scx_cscheds.nix    | 5 +++--
 pkgs/os-specific/linux/scx/scx_full.nix       | 1 +
 pkgs/os-specific/linux/scx/scx_rustscheds.nix | 2 +-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/scx/scx_cscheds.nix b/pkgs/os-specific/linux/scx/scx_cscheds.nix
index 328710f4831e..c9f419c59b3c 100644
--- a/pkgs/os-specific/linux/scx/scx_cscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_cscheds.nix
@@ -10,7 +10,7 @@
   libseccomp,
 }:
 
-llvmPackages.stdenv.mkDerivation (finalAttrs: {
+llvmPackages.stdenv.mkDerivation {
   pname = "scx_cscheds";
   inherit (scx.rustscheds) version src;
 
@@ -57,5 +57,6 @@ llvmPackages.stdenv.mkDerivation (finalAttrs: {
       It is recommended to use the latest kernel for the best compatibility.
       :::
     '';
+    homepage = "https://github.com/sched-ext/scx/tree/main/scheds/c";
   };
-})
+}
diff --git a/pkgs/os-specific/linux/scx/scx_full.nix b/pkgs/os-specific/linux/scx/scx_full.nix
index 17797c6f3309..8edcfbee8c70 100644
--- a/pkgs/os-specific/linux/scx/scx_full.nix
+++ b/pkgs/os-specific/linux/scx/scx_full.nix
@@ -20,5 +20,6 @@ scx.cscheds.overrideAttrs (oldAttrs: {
       It is recommended to use the latest kernel for the best compatibility.
       :::
     '';
+    homepage = "https://github.com/sched-ext/scx";
   };
 })
diff --git a/pkgs/os-specific/linux/scx/scx_rustscheds.nix b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
index f39b001c3e34..87665e5a1c78 100644
--- a/pkgs/os-specific/linux/scx/scx_rustscheds.nix
+++ b/pkgs/os-specific/linux/scx/scx_rustscheds.nix
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       :::
     '';
 
-    homepage = "https://github.com/sched-ext/scx";
+    homepage = "https://github.com/sched-ext/scx/tree/main/scheds/rust";
     changelog = "https://github.com/sched-ext/scx/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl2Only;
     platforms = lib.platforms.linux;
