From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docuum: 0.27.1 -> 0.27.3
Date: Mon, 26 Oct 2026 18:24:46 +0000
Message-ID: <579331.patch.a3d2fd663930@nixpkgs.nixlore.dev>
In-Reply-To: <579331@nixpkgs.nixlore.dev>
References: <579331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579331/commits/a3d2fd663930eba2345f0f95b07f45b602bf0c7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docuum/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/do/docuum/package.nix b/pkgs/by-name/do/docuum/package.nix
index c63ac2a2b4f2..c5672db52d71 100644
--- a/pkgs/by-name/do/docuum/package.nix
+++ b/pkgs/by-name/do/docuum/package.nix
@@ -9,16 +9,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "docuum";
-  version = "0.27.1";
+  version = "0.27.3";
 
   src = fetchFromGitHub {
     owner = "stepchowfun";
     repo = "docuum";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-yy2mZx2eFgEpYVvO0Dgvf42b2rK+xMiIiF5tFz+1tV0=";
+    hash = "sha256-asK8vA8J0kUZQ1ntyrKXlpqhwTT0pkcsw6XYpi6lPtU=";
   };
 
-  cargoHash = "sha256-GVjVX942kAUWZuR7k4Yu1GS9DbSr9HMoM/rfdUVXX5o=";
+  cargoHash = "sha256-fWc34Iqc1oPbUIDSknfLV8rH0UDdv0c8w/d4FASwv4k=";
 
   checkFlags = [
     # fails, no idea why
