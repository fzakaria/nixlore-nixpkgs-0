From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-generate: 0.25.0 -> 0.25.1
Date: Thu, 22 Oct 2026 03:26:55 +0000
Message-ID: <577171.patch.68dddc5d987a@nixpkgs.nixlore.dev>
In-Reply-To: <577171@nixpkgs.nixlore.dev>
References: <577171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577171/commits/68dddc5d987a8a8dd07e7b0f7e9e1a199342355d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-generate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-generate/package.nix b/pkgs/by-name/ca/cargo-generate/package.nix
index 7d666d1aa709..53f79bffbb7c 100644
--- a/pkgs/by-name/ca/cargo-generate/package.nix
+++ b/pkgs/by-name/ca/cargo-generate/package.nix
@@ -12,16 +12,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-generate";
-  version = "0.25.0";
+  version = "0.25.1";
 
   src = fetchFromGitHub {
     owner = "cargo-generate";
     repo = "cargo-generate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-x0UkYgYJ1xe6ensm3yU5SEW+nnxHmnN+CbGCJXth8WQ=";
+    hash = "sha256-rkzCfHT1zfUbfao3ejeHVj5akBjx/JCxAeuKN/Kjh48=";
   };
 
-  cargoHash = "sha256-cXPks2uTUVnVyBXP9JT5Xm87pFkCvPHQy86R7vd2/zU=";
+  cargoHash = "sha256-RIMRgv0XSyMIxy7bW5ot+Ymyn7qSW5YALuqOL9ArxRM=";
 
   nativeBuildInputs = [ pkg-config ];
 
