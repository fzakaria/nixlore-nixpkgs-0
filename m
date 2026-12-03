From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] proxelar: 0.7.0 -> 0.8.0
Date: Thu, 03 Dec 2026 01:00:59 +0000
Message-ID: <596870.patch.988ba3a7ef34@nixpkgs.nixlore.dev>
In-Reply-To: <596870@nixpkgs.nixlore.dev>
References: <596870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596870/commits/988ba3a7ef34535d9f768437626bd2da82fc5415
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/proxelar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pr/proxelar/package.nix b/pkgs/by-name/pr/proxelar/package.nix
index 6d0be066863c..01713be1f16c 100644
--- a/pkgs/by-name/pr/proxelar/package.nix
+++ b/pkgs/by-name/pr/proxelar/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "proxelar";
-  version = "0.7.0";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "emanuele-em";
     repo = "proxelar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1XF5eoAGl5B6sX1j7nZs8vkfm+6vpn2ACOG/0scPkr0=";
+    hash = "sha256-DDJKHYAUY1cpgPuHLbdrcR9iuln1Ph3a6jLuzXn0jSM=";
   };
 
-  cargoHash = "sha256-KMEHI+ZchY9C1PF/AqBVbyUu2QkKf8QgJQ/g/RioSxA=";
+  cargoHash = "sha256-FbUCJd1M4BhQszcjuQZK5Xew9R2q55jJXvFosTOMv9o=";
 
   nativeBuildInputs = [
     clang
