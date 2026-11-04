From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] movim: 0.35.2 -> 0.35.4
Date: Wed, 04 Nov 2026 02:12:16 +0000
Message-ID: <582958.patch.5d51b00a20ec@nixpkgs.nixlore.dev>
In-Reply-To: <582958@nixpkgs.nixlore.dev>
References: <582958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582958/commits/5d51b00a20eca3caa9844f4a1fffff5586811e92
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/movim/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index f3ae6bb87838..28912b4317f6 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -62,13 +62,13 @@ let
 in
 php.buildComposerProject2 (finalAttrs: {
   pname = "movim";
-  version = "0.35.2";
+  version = "0.35.4";
 
   src = fetchFromGitHub {
     owner = "movim";
     repo = "movim";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-rHPJYz8zjzUmKFEuSZU76LReZfUA1YCQL1f4fHn/2p4=";
+    hash = "sha256-UKKJQhQeU8kJHCjciH2sSobO12px1BcBDyy6kt+s4mY=";
   };
 
   php = php.buildEnv (
@@ -127,7 +127,7 @@ php.buildComposerProject2 (finalAttrs: {
     nativeBuildInputs = [ gitMinimal ];
   };
 
-  vendorHash = "sha256-K2DM+VO4mL1U4q5rv9JgAmdqmaVcFO4KBj41dNBwVME=";
+  vendorHash = "sha256-KINOKaBtv0fVNYyihtvRzgCJmh/HFURvhxSJjjMOt74=";
 
   postPatch = ''
     # Our modules are already wrapped, removes missing *.so warnings;
