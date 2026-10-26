From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] beamPackages.expert: 0.1.11 -> 0.2.2
Date: Mon, 26 Oct 2026 02:14:59 +0000
Message-ID: <579050.patch.a628da9d18f1@nixpkgs.nixlore.dev>
In-Reply-To: <579050@nixpkgs.nixlore.dev>
References: <579050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579050/commits/a628da9d18f1fed64e1024127c175f6918a206b6
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/expert-lsp/expert/blob/v0.2.2/CHANGELOG.md
---
 pkgs/development/beam-modules/expert/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/beam-modules/expert/default.nix b/pkgs/development/beam-modules/expert/default.nix
index 190682d0ae53..c33685022c34 100644
--- a/pkgs/development/beam-modules/expert/default.nix
+++ b/pkgs/development/beam-modules/expert/default.nix
@@ -9,19 +9,19 @@
 
 mixRelease (finalAttrs: {
   pname = "expert";
-  version = "0.1.11";
+  version = "0.2.2";
 
   src = fetchFromGitHub {
     owner = "expert-lsp";
     repo = "expert";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AgI5Cg0ZJp8Ia28mXSdIUNwQ2riEpddmvPtOW83gvmw=";
+    hash = "sha256-tXTETzlUCz17YqOrfOD5veQwftj4zKZ7bjFpGnKdORU=";
   };
 
   mixFodDeps = fetchMixDeps {
     pname = "mix-deps-${finalAttrs.pname}";
     inherit (finalAttrs) src version;
-    hash = "sha256-IKAp+FSDEl+cGugxRvZ/We2rYDq8DaA88goFADQ5OKU=";
+    hash = "sha256-0XyfrMK4tucWgHDQySECtDw+wcW/EkTRCOht1nTTpJA=";
 
     preConfigure = ''
       cd apps/expert
@@ -34,7 +34,7 @@ mixRelease (finalAttrs: {
     pname = "mix-deps-expert-engine";
 
     inherit (finalAttrs) src version;
-    hash = "sha256-wpU4BUzyEEDlKI9SFjKT/NybqB7RF/ilQoTQk3oXN1A=";
+    hash = "sha256-ELLpCr47FGjs3K0nu5RWGgoEdWbDtm6Fx8jutg9Enmo=";
 
     preConfigure = ''
       cd apps/engine
