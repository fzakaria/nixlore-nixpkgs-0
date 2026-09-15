From: "Miroslav Prasil" <miroslav@prasil.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mise: 2026.8.6 -> 2026.9.9
Date: Tue, 15 Sep 2026 20:56:26 +0000
Message-ID: <563702.patch.a9dc3b24bd03@nixpkgs.nixlore.dev>
In-Reply-To: <563702@nixpkgs.nixlore.dev>
References: <563702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563702/commits/a9dc3b24bd03e4cb9a286abbabce4864e8c24b4c
X-GitHub-Login: mprasil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mise/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/mise/package.nix b/pkgs/by-name/mi/mise/package.nix
index 39253c125873..1485cba71157 100644
--- a/pkgs/by-name/mi/mise/package.nix
+++ b/pkgs/by-name/mi/mise/package.nix
@@ -22,16 +22,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mise";
-  version = "2026.8.6";
+  version = "2026.9.9";
 
   src = fetchFromGitHub {
     owner = "jdx";
     repo = "mise";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dm+cIb6i+npYSIUfxaEi3ohumeT9lXXlQwYREndwZFE=";
+    hash = "sha256-WIOyd5pbDHfODp2E9q/G6r5CyYQIuHtUkdsb4G+xaOM=";
   };
 
-  cargoHash = "sha256-VzRNo2fa4n4oOw27itjFebKpIhSdm8UmI/xdBBJIh9g=";
+  cargoHash = "sha256-djDXrMfcQYyvk+7B1WYP5s8smfhvWYvjsQJb0tsx3qk=";
 
   nativeBuildInputs = [
     installShellFiles
