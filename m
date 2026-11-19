From: =?utf-8?q?Dennis_Vestergaard_V=C3=A6rum?= <github@varum.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cobang: 2.8.0 -> 2.11.1
Date: Thu, 19 Nov 2026 12:32:11 +0000
Message-ID: <590420.patch.fbf9fbef3038@nixpkgs.nixlore.dev>
In-Reply-To: <590420@nixpkgs.nixlore.dev>
References: <590420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590420/commits/fbf9fbef303812d045d185c88ab3d002e2664450
X-GitHub-Login: dvaerum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/cobang/package.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/cobang/package.nix b/pkgs/by-name/co/cobang/package.nix
index 4f0681192a14..aae5135fe72e 100644
--- a/pkgs/by-name/co/cobang/package.nix
+++ b/pkgs/by-name/co/cobang/package.nix
@@ -14,18 +14,18 @@
   pipewire,
   pkg-config,
   wrapGAppsHook4,
+  librsvg,
 }:
-
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "cobang";
-  version = "2.8.0";
+  version = "2.11.1";
   pyproject = false; # Built with meson
 
   src = fetchFromGitHub {
     owner = "hongquan";
     repo = "CoBang";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NU7APm3N3vkUHvsjLnjdn25yf2sslEvB+XzPxhYedQY=";
+    hash = "sha256-NfcXuDFgWhafOII+gCmgVL41ItwcIeF8LKG9U8VBSM4=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +37,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
     ninja
     pkg-config
     wrapGAppsHook4
+    librsvg
   ];
 
   buildInputs = [
