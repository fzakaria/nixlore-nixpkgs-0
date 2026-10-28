From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sizelint: 0.1.5 -> 0.1.6
Date: Wed, 28 Oct 2026 02:58:58 +0000
Message-ID: <579905.patch.d558581c0fcd@nixpkgs.nixlore.dev>
In-Reply-To: <579905@nixpkgs.nixlore.dev>
References: <579905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579905/commits/d558581c0fcd51d37047da709eebac55612a326f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/si/sizelint/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/si/sizelint/package.nix b/pkgs/by-name/si/sizelint/package.nix
index 0e87404b9634..f8da97ce2928 100644
--- a/pkgs/by-name/si/sizelint/package.nix
+++ b/pkgs/by-name/si/sizelint/package.nix
@@ -9,20 +9,20 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "sizelint";
-  version = "0.1.5";
+  version = "0.1.6";
 
   src = fetchFromGitHub {
     owner = "a-kenji";
     repo = "sizelint";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-m8Pd7Bnz++5k6J4stbKVd8Y596Y+52xbF0zFJVhdfzI=";
+    hash = "sha256-QA8K17opiA1HAyMLuete/1SA5jph0M6YvsS7Z4cr0T8=";
   };
 
   nativeBuildInputs = [ installShellFiles ];
 
   nativeCheckInputs = [ git ];
 
-  cargoHash = "sha256-7cDZrRNTGPdzbvVNt3/HTp7PgoH2txX26RCxdpeo4dM=";
+  cargoHash = "sha256-ml5qho/hk9akgOqPaTK8yG29mSpsksCzDaed7Izk078=";
 
   postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
     installShellCompletion --cmd sizelint \
