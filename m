From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_movim:_0.35_=E2=86=92_0.35.1?=
Date: Mon, 21 Sep 2026 13:13:34 +0000
Message-ID: <565546.patch.03ef7000a1ac@nixpkgs.nixlore.dev>
In-Reply-To: <565546@nixpkgs.nixlore.dev>
References: <565546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565546/commits/03ef7000a1ac5bcba10d7c59aa224ae0f32ebfa7
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/movim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index f8a618b11ff9..cb8d4ece45bd 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -45,13 +45,13 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "movim";
-  version = "0.35";
+  version = "0.35.1";
 
   src = fetchFromGitHub {
     owner = "movim";
     repo = "movim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XUjqUP0VNvh+1Txyq0arL4+8HSalhVmDshdrvEtUEt0=";
+    hash = "sha256-dZCfBDFKlzai3g/XV74l9ualI+WpKXTETH/Gaek5OO8=";
   };
 
   php = php.buildEnv (
@@ -108,7 +108,7 @@ php.buildComposerProject2 (finalAttrs: {
     nativeBuildInputs = [ gitMinimal ];
   };
 
-  vendorHash = "sha256-Oc0+OAtmHP9/L79fQmV1xW8HC5SPyI3hDLGxyzzQaDw=";
+  vendorHash = "sha256-uZONS52DLCkaxU2T5xu+sOJYgnG1oGXN9TDPe6gk9Rs=";
 
   postPatch = ''
     # Our modules are already wrapped, removes missing *.so warnings;
