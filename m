From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cargo-deny: 0.21.0 -> 0.22.2
Date: Sat, 28 Nov 2026 16:41:38 +0000
Message-ID: <594629.patch.c41b67be3fc9@nixpkgs.nixlore.dev>
In-Reply-To: <594629@nixpkgs.nixlore.dev>
References: <594629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594629/commits/c41b67be3fc9dc9f4f00304c08cda27639449d1f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cargo-deny/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ca/cargo-deny/package.nix b/pkgs/by-name/ca/cargo-deny/package.nix
index ce02e45a85a9..46d3ff145b38 100644
--- a/pkgs/by-name/ca/cargo-deny/package.nix
+++ b/pkgs/by-name/ca/cargo-deny/package.nix
@@ -8,16 +8,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "cargo-deny";
-  version = "0.21.0";
+  version = "0.22.2";
 
   src = fetchFromGitHub {
     owner = "EmbarkStudios";
     repo = "cargo-deny";
     tag = finalAttrs.version;
-    hash = "sha256-ncn4RiuGPTl6KGQLsIr7oDge2AaVJ4tTFVksx/ebbc4=";
+    hash = "sha256-4t7iRt4cNF0V1FADKJCT/GAmkIya1Zc9aV1aCxktIoU=";
   };
 
-  cargoHash = "sha256-XXzqijwhI9HKCdDyji9ZOBReS8YcxHFMQ7SSjxYZonQ=";
+  cargoHash = "sha256-XabnyVEsrJIvIYdcbLpM4t6Uqn5sHXxKLRgafuyHNs4=";
 
   nativeBuildInputs = [
     pkg-config
