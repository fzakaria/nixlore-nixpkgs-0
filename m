From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_movim:_0.35.4_=E2=86=92_0.35.5?=
Date: Thu, 05 Nov 2026 04:50:13 +0000
Message-ID: <583465.patch.41a9e608f794@nixpkgs.nixlore.dev>
In-Reply-To: <583465@nixpkgs.nixlore.dev>
References: <583465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583465/commits/41a9e608f79475e15d9e126d1b99461a412babb9
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/movim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index 28912b4317f6..81e4cb6b6663 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -62,13 +62,13 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "movim";
-  version = "0.35.4";
+  version = "0.35.5";
 
   src = fetchFromGitHub {
     owner = "movim";
     repo = "movim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UKKJQhQeU8kJHCjciH2sSobO12px1BcBDyy6kt+s4mY=";
+    hash = "sha256-YDXEdhtubI0ZGUwiRoCe+Wh4ieHOMmUODs3waE7xb0U=";
   };
 
   php = php.buildEnv (
@@ -127,7 +127,7 @@ php.buildComposerProject2 (finalAttrs: {
     nativeBuildInputs = [ gitMinimal ];
   };
 
-  vendorHash = "sha256-KINOKaBtv0fVNYyihtvRzgCJmh/HFURvhxSJjjMOt74=";
+  vendorHash = "sha256-kExcDTbez7xmnGZQIwcul47JFwiU7A/RjwUj2G4nfwk=";
 
   postPatch = ''
     # Our modules are already wrapped, removes missing *.so warnings;
