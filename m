From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: 1.83.1 -> 1.84.0
Date: Sat, 22 Aug 2026 01:01:21 +0000
Message-ID: <555268.patch.d76a5b531e8b@nixpkgs.nixlore.dev>
In-Reply-To: <555268@nixpkgs.nixlore.dev>
References: <555268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555268/commits/d76a5b531e8b36c63a501f671450515af56e269a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopush-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index 56f1a5cf2e9f..c81892e4addb 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -47,7 +47,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autopush";
-  version = "1.83.1";
+  version = "1.84.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -61,10 +61,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "autopush-rs";
     tag = finalAttrs.version;
-    hash = "sha256-T1FLDDAIU+YEdDRY11XzUvxKQS3ETqufDC7B4U5vyFk=";
+    hash = "sha256-eFxoIJ3R0o8lq3SvGUfrA9o1YsagjUKTGdZorhEFaUk=";
   };
 
-  cargoHash = "sha256-a413jA5s6EcjwF6Jxf8Mnqxv4ULVwXRzpUTnLv2CkCg=";
+  cargoHash = "sha256-1qbmmufZR24GDmfkqwuAkForVII4GQsFbe1npcmmYs4=";
 
   nativeBuildInputs = [
     pkg-config
