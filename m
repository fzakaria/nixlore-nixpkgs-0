From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/3]_movim:_0.35.1_=E2=86=92_0.35.2?=
Date: Fri, 23 Oct 2026 16:21:27 +0000
Message-ID: <577935.patch.e92811132eeb@nixpkgs.nixlore.dev>
In-Reply-To: <577935@nixpkgs.nixlore.dev>
References: <577935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577935/commits/e92811132eeb373bf27696eff4105ad3c4a116e3
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/movim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index cb8d4ece45bd..5952193c5c0f 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -45,13 +45,13 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "movim";
-  version = "0.35.1";
+  version = "0.35.2";
 
   src = fetchFromGitHub {
     owner = "movim";
     repo = "movim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dZCfBDFKlzai3g/XV74l9ualI+WpKXTETH/Gaek5OO8=";
+    hash = "sha256-rHPJYz8zjzUmKFEuSZU76LReZfUA1YCQL1f4fHn/2p4=";
   };
 
   php = php.buildEnv (
@@ -108,7 +108,7 @@ php.buildComposerProject2 (finalAttrs: {
     nativeBuildInputs = [ gitMinimal ];
   };
 
-  vendorHash = "sha256-uZONS52DLCkaxU2T5xu+sOJYgnG1oGXN9TDPe6gk9Rs=";
+  vendorHash = "sha256-K2DM+VO4mL1U4q5rv9JgAmdqmaVcFO4KBj41dNBwVME=";
 
   postPatch = ''
     # Our modules are already wrapped, removes missing *.so warnings;
