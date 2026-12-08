From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-deny: 0.22.2 -> 0.22.3
Date: Tue, 08 Dec 2026 10:56:37 +0000
Message-ID: <599186.patch.be6e7f46b7c0@nixpkgs.nixlore.dev>
In-Reply-To: <599186@nixpkgs.nixlore.dev>
References: <599186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599186/commits/be6e7f46b7c073b754fe71ace3fd7343939274c6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-deny/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-deny/package.nix b/pkgs/by-name/ca/cargo-deny/package.nix
index 46d3ff145b38..7ab7d27a596b 100644
--- a/pkgs/by-name/ca/cargo-deny/package.nix
+++ b/pkgs/by-name/ca/cargo-deny/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-deny";
-  version = "0.22.2";
+  version = "0.22.3";
 
   src = fetchFromGitHub {
     owner = "EmbarkStudios";
     repo = "cargo-deny";
     tag = finalAttrs.version;
-    hash = "sha256-4t7iRt4cNF0V1FADKJCT/GAmkIya1Zc9aV1aCxktIoU=";
+    hash = "sha256-h6nqXTrinEQ7vf+trzg9z73YSZwzNQyOGzyDxb5VCM8=";
   };
 
-  cargoHash = "sha256-XabnyVEsrJIvIYdcbLpM4t6Uqn5sHXxKLRgafuyHNs4=";
+  cargoHash = "sha256-/E5u/ya6wbpzyWHHYsDnoLqd3vyzLOPAlCLIUWHRkWg=";
 
   nativeBuildInputs = [
     pkg-config
