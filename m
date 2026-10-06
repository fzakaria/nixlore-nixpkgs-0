From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprisence: 1.8.8 -> 1.9.0
Date: Tue, 06 Oct 2026 14:42:09 +0000
Message-ID: <570911.patch.5e4c48063c3e@nixpkgs.nixlore.dev>
In-Reply-To: <570911@nixpkgs.nixlore.dev>
References: <570911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570911/commits/5e4c48063c3e7ce1a961293bc029ad18209a512c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mprisence/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
index fea1dd9fc9dc..211058535ab2 100644
--- a/pkgs/by-name/mp/mprisence/package.nix
+++ b/pkgs/by-name/mp/mprisence/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mprisence";
-  version = "1.8.8";
+  version = "1.9.0";
 
   src = fetchFromGitHub {
     owner = "lazykern";
     repo = "mprisence";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+TZnhA9z6duk7d9U2OBPlXJyrTFoVyKRIS35l6E62/c=";
+    hash = "sha256-bEanqZC31BpUpzJeafaOcfP1CdyWa4EveMAKUYVcodY=";
   };
 
-  cargoHash = "sha256-B3Z/GkHOy4R9hhRZtVIItHs6J6wQSNVv0KNGF2/NSlo=";
+  cargoHash = "sha256-swwesLJnexoJtc/cfm4TtwmXYTD0S4IwNSnJTdEXG4A=";
 
   nativeBuildInputs = [ pkg-config ];
 
