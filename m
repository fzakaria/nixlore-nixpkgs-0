From: "Vollate" <uint44t@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gui-for-singbox: 1.25.4 -> 1.26.1
Date: Wed, 22 Jul 2026 18:10:52 +0000
Message-ID: <544628.patch.9e52eb440001@nixpkgs.nixlore.dev>
In-Reply-To: <544628@nixpkgs.nixlore.dev>
References: <544628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544628/commits/9e52eb44000183ef8b035babb8cea042a4a81b3e
X-GitHub-Login: vollate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gui-for-singbox/frontend-runtime-path.patch  | 16 ++++++++--------
 pkgs/by-name/gu/gui-for-singbox/package.nix      |  8 ++++----
 2 files changed, 12 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch b/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
index 66cc8a421dc6..04416a5f482a 100644
--- a/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
+++ b/pkgs/by-name/gu/gui-for-singbox/frontend-runtime-path.patch
@@ -57,14 +57,14 @@ diff -ruN a/src/stores/kernelApi.ts b/src/stores/kernelApi.ts
 diff -ruN a/src/types/app.d.ts b/src/types/app.d.ts
 --- a/src/types/app.d.ts
 +++ b/src/types/app.d.ts
-@@ -19,6 +19,7 @@
-   appName: string
-   appVersion: string
-   basePath: string
-+  configPath: string
-   appPath: string
-   os: OS
-   arch: string
+@@ -17,6 +17,7 @@
+     appName: string
+     appVersion: string
+     basePath: string
++    configPath: string
+     appPath: string
+     os: OS
+     arch: string
 diff -ruN a/src/views/PluginsView/index.vue b/src/views/PluginsView/index.vue
 --- a/src/views/PluginsView/index.vue
 +++ b/src/views/PluginsView/index.vue
diff --git a/pkgs/by-name/gu/gui-for-singbox/package.nix b/pkgs/by-name/gu/gui-for-singbox/package.nix
index 8245518cc16e..b51696b81345 100644
--- a/pkgs/by-name/gu/gui-for-singbox/package.nix
+++ b/pkgs/by-name/gu/gui-for-singbox/package.nix
@@ -20,13 +20,13 @@
 
 let
   pname = "gui-for-singbox";
-  version = "1.25.4";
+  version = "1.26.1";
 
   src = fetchFromGitHub {
     owner = "GUI-for-Cores";
     repo = "GUI.for.SingBox";
     tag = "v${version}";
-    hash = "sha256-+2MdFF1iufbPJvf5XGrM9t9vaY7BNdIu/vSWgAKcbvQ=";
+    hash = "sha256-MXcn9s+FAuOnPpiDBO8fnqzE74wg6noZRxQtpIXr1Sw=";
   };
 
   metaCommon = {
@@ -58,7 +58,7 @@ let
         ;
       pnpm = pnpm_10;
       fetcherVersion = 3;
-      hash = "sha256-BrDO9xdMuMnhXPAd9QvtU4R1W1WacnsVcGde+WFjvGA=";
+      hash = "sha256-NB5Tn9cTCUctRiEMnjphs30P04v6V0eo52k2MUsvd1U=";
     };
 
     buildPhase = ''
@@ -89,7 +89,7 @@ buildGo126Module {
 
   patches = [ ./xdg-path-and-restart-patch.patch ];
 
-  vendorHash = "sha256-Xi/EgMLex25p2tmRHEldCv6hgUKIpLJTmrMpHPGLY5M=";
+  vendorHash = "sha256-cApwC//nM+5yJwrTDbjb/0+hcs9Bd10MM7L/lPxq8Og=";
 
   nativeBuildInputs = [
     autoPatchelfHook
