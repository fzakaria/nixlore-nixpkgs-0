From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/23] everest: 6642 -> 6662
Date: Wed, 04 Nov 2026 10:08:21 +0000
Message-ID: <583126.patch.f7fa539d2090@nixpkgs.nixlore.dev>
In-Reply-To: <583126@nixpkgs.nixlore.dev>
References: <583126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583126/commits/f7fa539d209068a379d074bb9ded6c0bb2decb8a
X-GitHub-Login: highghlow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ev/everest-bin/package.nix | 6 +++---
 pkgs/by-name/ev/everest/package.nix     | 6 +++---
 2 files changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/ev/everest-bin/package.nix b/pkgs/by-name/ev/everest-bin/package.nix
index fb7f35df0cff..fced5b17fec2 100644
--- a/pkgs/by-name/ev/everest-bin/package.nix
+++ b/pkgs/by-name/ev/everest-bin/package.nix
@@ -8,15 +8,15 @@
 
 let
   pname = "everest";
-  version = "6642";
+  version = "6662";
   phome = "$out/lib/Celeste";
 in
 stdenvNoCC.mkDerivation {
   inherit pname version;
   src = fetchzip {
-    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6642.0/main.zip";
+    url = "https://github.com/EverestAPI/Everest/releases/download/stable-1.6662.0/main.zip";
     extension = "zip";
-    hash = "sha256-BydT3wZPWiTdDJtJCVQ3tyLt5X7VHCHct1jS7bZ+GKU=";
+    hash = "sha256-5a0vNO1gGU/kWTb7OWxZzJsOawwIwKRHx/QiT5jp3ys=";
   };
   buildInputs = [
     icu
diff --git a/pkgs/by-name/ev/everest/package.nix b/pkgs/by-name/ev/everest/package.nix
index f42970ded7c2..db497a5d3e64 100644
--- a/pkgs/by-name/ev/everest/package.nix
+++ b/pkgs/by-name/ev/everest/package.nix
@@ -11,8 +11,8 @@
 
 let
   pname = "everest";
-  version = "6642";
-  rev = "5abd7876821223c20711c1844a5187321d6e904c";
+  version = "6662";
+  rev = "322fb9e19d890564b997657fe362d8d44b1f338d";
   phome = "$out/lib/Celeste";
 in
 buildDotnetModule {
@@ -25,7 +25,7 @@ buildDotnetModule {
     fetchSubmodules = true;
     # TODO: use leaveDotGit = true and modify external/MonoMod in postFetch to please SourceLink
     # Microsoft.SourceLink.Common.targets(53,5): warning : Source control information is not available - the generated source link is empty.
-    hash = "sha256-3I/cIW/7q8y8C0PduAHmKNQx1IVZFD7i7dzoXa2GDE8=";
+    hash = "sha256-GgHZdSKL2evfMJztOn144nlYpZ59Y3tdEqzlSB48Ebw=";
   };
 
   nativeBuildInputs = [ autoPatchelfHook ];
