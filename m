From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] restate: 1.7.7 -> 1.7.9
Date: Sat, 05 Sep 2026 23:55:17 +0000
Message-ID: <560359.patch.c88af47d88e8@nixpkgs.nixlore.dev>
In-Reply-To: <560359@nixpkgs.nixlore.dev>
References: <560359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560359/commits/c88af47d88e841a1a337f83450ef6d4e6fbf27c5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/restate/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/restate/package.nix b/pkgs/by-name/re/restate/package.nix
index f2ebd7b00c52..f02c57829748 100644
--- a/pkgs/by-name/re/restate/package.nix
+++ b/pkgs/by-name/re/restate/package.nix
@@ -26,16 +26,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "restate";
-  version = "1.7.7";
+  version = "1.7.9";
 
   src = fetchFromGitHub {
     owner = "restatedev";
     repo = "restate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-uM1/ZwAyneU0KmCcJS5ogSgMUmnrMeLAI8iPcNQMfSg=";
+    hash = "sha256-MAUJl0vzr2daWbpTYI5t5scvfujKdLFvuSze6h1knYo=";
   };
 
-  cargoHash = "sha256-c0qNFoyQCY2EWIPf/Ge6OTsQKyA5/52ahwdxyduJFCQ=";
+  cargoHash = "sha256-SZOByNnSerZo9KWbaNFo1yJ314JCfIcge6gbNgkSL6w=";
 
   env = {
     PROTOC = lib.getExe protobuf;
