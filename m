From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vimPlugins.jupynvim: 0.4.4 -> 0.4.5
Date: Wed, 02 Sep 2026 22:29:00 +0000
Message-ID: <559307.patch.df6bec7be70f@nixpkgs.nixlore.dev>
In-Reply-To: <559307@nixpkgs.nixlore.dev>
References: <559307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559307/commits/df6bec7be70f43db48e0a3c704a6aa146a54a5a3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../editors/vim/plugins/non-generated/jupynvim/default.nix  | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
index 1d3c70866d6a..bc528d160b39 100644
--- a/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
+++ b/pkgs/applications/editors/vim/plugins/non-generated/jupynvim/default.nix
@@ -6,12 +6,12 @@
   vimUtils,
 }:
 let
-  version = "0.4.4";
+  version = "0.4.5";
   src = fetchFromGitHub {
     owner = "sheng-tse";
     repo = "jupynvim";
     tag = "v${version}";
-    hash = "sha256-DJinRfxOoSj8xnWUnpPd14mA8zMQmLhavmJsUz4h2XQ=";
+    hash = "sha256-G8vyhsTfHtbE7foqj1HNJNMg3TYeO/Nd4ofRS+SVPUo=";
   };
   jupynvim-core = rustPlatform.buildRustPackage {
     pname = "jupynvim-core";
@@ -19,7 +19,7 @@ let
 
     sourceRoot = "${src.name}/core";
 
-    cargoHash = "sha256-cZKHYCFtzU1ULNp7TY/4/l6SrzGF3ghnBF5y5nvxuWw=";
+    cargoHash = "sha256-7zMuo7evZrer8CXAwbrZtLv/LdOuoZK95sMgyqs5P0I=";
 
     meta.mainProgram = "jupynvim-core";
   };
