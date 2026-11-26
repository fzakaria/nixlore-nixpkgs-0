From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tdarr: 3.06.00 -> 3.10.00
Date: Thu, 26 Nov 2026 14:37:43 +0000
Message-ID: <593660.patch.b365f47c2ded@nixpkgs.nixlore.dev>
In-Reply-To: <593660@nixpkgs.nixlore.dev>
References: <593660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593660/commits/b365f47c2ded3441bcbec54501ca07b81cd97a30
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/td/tdarr/node.nix    | 6 +++---
 pkgs/by-name/td/tdarr/package.nix | 2 +-
 pkgs/by-name/td/tdarr/server.nix  | 6 +++---
 3 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/td/tdarr/node.nix b/pkgs/by-name/td/tdarr/node.nix
index 3e60c8b9f571..456f5b9ced0e 100644
--- a/pkgs/by-name/td/tdarr/node.nix
+++ b/pkgs/by-name/td/tdarr/node.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "node";
 
   hashes = {
-    linux_x64 = "sha256-sUZgyPraowXzPawQcSKAFPDYijdxWr4hAn8I8YGk6X0=";
-    linux_arm64 = "sha256-QBMYIBK3x9Getjg+vt8ZH9vLdZaFVSqVrat3RxOGJCw=";
-    darwin_arm64 = "sha256-+HM6Hxy97zn5Id20cz13fLlATQLUoUxO/sWVBjV9tq4=";
+    linux_x64 = "sha256-pT0zHp5KGDQp+c0vXsw0lhghrBCH/IAqc0t1tM5zWBM=";
+    linux_arm64 = "sha256-k3doWqSm18KYvksvcCw/fxF3AGfz2KYPzCas1ffLd70=";
+    darwin_arm64 = "sha256-bfwKlZsiQB60BSgKx1AbcE8XJ7lsO+AyQe/a109VU1c=";
   };
 
   includeInPath = [ ccextractor ];
diff --git a/pkgs/by-name/td/tdarr/package.nix b/pkgs/by-name/td/tdarr/package.nix
index ad2587e4fe39..fc154c7693bc 100644
--- a/pkgs/by-name/td/tdarr/package.nix
+++ b/pkgs/by-name/td/tdarr/package.nix
@@ -5,7 +5,7 @@
 }:
 
 let
-  version = "3.06.00";
+  version = "3.10.00";
 
   mkTdarr = callPackage ./mktdarr.nix { inherit version; };
   server = callPackage ./server.nix { inherit mkTdarr; };
diff --git a/pkgs/by-name/td/tdarr/server.nix b/pkgs/by-name/td/tdarr/server.nix
index 83e5dca95441..b041e3da1719 100644
--- a/pkgs/by-name/td/tdarr/server.nix
+++ b/pkgs/by-name/td/tdarr/server.nix
@@ -5,9 +5,9 @@ mkTdarr {
   component = "server";
 
   hashes = {
-    linux_x64 = "sha256-ZyWs710xd34+fj2jCRKIJGe6by6Id3vlIy/golumi0o=";
-    linux_arm64 = "sha256-cmhRNZJTflRS3eFGFXTnbX3d8NfOUzXxzG5XWNl5iPM=";
-    darwin_arm64 = "sha256-A+W/hTELVm8aVUvhN49NO5KbI88MmJsH2ktre4GTM3s=";
+    linux_x64 = "sha256-f+yoe72zIG9MfmNccMfC9r8GNrYG9JNawD+LrxJI1wM=";
+    linux_arm64 = "sha256-dCOzQAoiw84ZoHmKKQN8SMI4vS5LTVGkVetEu3g9cvc=";
+    darwin_arm64 = "sha256-xKscszjhPL0KtEHb9rGUPhHV9ZTtPB5KwgYIlH0Evow=";
   };
 
   includeInPath = [ ccextractor ];
