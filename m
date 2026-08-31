From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] autopush-rs: 1.83.1 -> 1.86.0
Date: Mon, 31 Aug 2026 20:36:57 +0000
Message-ID: <558536.patch.31a586749562@nixpkgs.nixlore.dev>
In-Reply-To: <558536@nixpkgs.nixlore.dev>
References: <558536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558536/commits/31a5867495625bdc7c3c660e5eeda1058183a6c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/autopush-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/autopush-rs/package.nix b/pkgs/by-name/au/autopush-rs/package.nix
index e5dfc78001f3..d1698e83e92f 100644
--- a/pkgs/by-name/au/autopush-rs/package.nix
+++ b/pkgs/by-name/au/autopush-rs/package.nix
@@ -47,7 +47,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "autopush";
-  version = "1.83.1";
+  version = "1.86.0";
 
   __structuredAttrs = true;
 
@@ -60,12 +60,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mozilla-services";
     repo = "autopush-rs";
     tag = finalAttrs.version;
-    hash = "sha256-T1FLDDAIU+YEdDRY11XzUvxKQS3ETqufDC7B4U5vyFk=";
+    hash = "sha256-7qK+pkW6/L5WaOln1EGgkIadHUfVU58As0PXMX8bMZQ=";
   };
 
   patches = [ ./0001-delete-acked-messages.patch ]; # See https://github.com/mozilla-services/autopush-rs/pull/1234
 
-  cargoHash = "sha256-a413jA5s6EcjwF6Jxf8Mnqxv4ULVwXRzpUTnLv2CkCg=";
+  cargoHash = "sha256-UAdDTy2zHJHFreqKp0njt/3Pml4K1ZFlhhi5SI4dHh8=";
 
   nativeBuildInputs = [
     pkg-config
