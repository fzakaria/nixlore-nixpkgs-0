From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microsoft-edge: 157.0.4341.46 -> 157.0.4341.57
Date: Fri, 13 Nov 2026 02:37:42 +0000
Message-ID: <587476.patch.d6902003c75e@nixpkgs.nixlore.dev>
In-Reply-To: <587476@nixpkgs.nixlore.dev>
References: <587476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587476/commits/d6902003c75ef2e4fc0f4976006443aac279f15f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/microsoft-edge/package.nix | 10 +++++-----
 pkgs/by-name/ms/msedgedriver/package.nix   |  8 ++++----
 2 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/mi/microsoft-edge/package.nix b/pkgs/by-name/mi/microsoft-edge/package.nix
index ad74d352f728..d18698e2b201 100644
--- a/pkgs/by-name/mi/microsoft-edge/package.nix
+++ b/pkgs/by-name/mi/microsoft-edge/package.nix
@@ -186,11 +186,11 @@ let
 
   linux = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.46";
+    version = "157.0.4341.57";
 
     src = fetchurl {
       url = "https://packages.microsoft.com/repos/edge/pool/main/m/microsoft-edge-stable/microsoft-edge-stable_${finalAttrs.version}-1_amd64.deb";
-      hash = "sha256-siWFUA5tA2bZWcwQz1hk/BooUkuiseuX6tPrfuNRtho=";
+      hash = "sha256-NI0/4L6ZichpTGbVZtEY26JzBEWZ4/UP0h9HtQ15LVU=";
     };
 
     # With strictDeps on, some shebangs were not being patched correctly
@@ -296,12 +296,12 @@ let
 
   darwin = stdenvNoCC.mkDerivation (finalAttrs: {
     inherit pname meta;
-    version = "157.0.4341.46";
-    uuid = "cc6974cc-a34f-42a9-b599-b63727d33cb1";
+    version = "157.0.4341.57";
+    uuid = "4954144b-ab73-4063-96c5-df06a4f523a8";
 
     src = fetchurl {
       url = "https://msedge.sf.dl.delivery.mp.microsoft.com/filestreamingservice/files/${finalAttrs.uuid}/MicrosoftEdge-${finalAttrs.version}.dmg";
-      hash = "sha256-sPMGCtmVNpIuiI5882yWLaFJSdsR9pdfjbU7Tj5jvNE=";
+      hash = "sha256-cHdtpiHwIMNmzqh2IPQpQLmrYVwDHvVlGBfhD8VRQd4=";
     };
 
     dontPatch = true;
diff --git a/pkgs/by-name/ms/msedgedriver/package.nix b/pkgs/by-name/ms/msedgedriver/package.nix
index f897564ffe71..16ce7fc1abf4 100644
--- a/pkgs/by-name/ms/msedgedriver/package.nix
+++ b/pkgs/by-name/ms/msedgedriver/package.nix
@@ -12,7 +12,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "msedgedriver";
-  version = "157.0.4341.46";
+  version = "157.0.4341.57";
 
   src =
     let
@@ -28,9 +28,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       url = "https://msedgedriver.microsoft.com/${finalAttrs.version}/edgedriver_${driverArch}.zip";
       hash =
         {
-          mac64_m1 = "sha256-0PUCj9jMn831oPKKEcxFje9BxwjqHcZsHIvGYhn4hAI=";
-          mac64 = "sha256-DZAAmqwmVqWs9u3YK9ZiXnURXOtMwAgdtfJITM0w/zs=";
-          linux64 = "sha256-fT6TRpWscnfjO5bpEuNEc5s/yiuc86/3c0rpmzEZNpc=";
+          mac64_m1 = "sha256-IqW4ENYFfI5tT4AWY1i1h9wZq3X2zm/HSPRbqUF3aZQ=";
+          mac64 = "sha256-8wq1hKvBY38XBMn7Zq1kT7p1qEbLnOXPXcFnBgBXY5U=";
+          linux64 = "sha256-cc4B6vg4P+sUD3dm9wUxy1u4ZY2I0c/NVgOt8wruoCg=";
         }
         .${driverArch};
       stripRoot = false;
