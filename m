From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openssl_3: 3.0.21 -> 3.0.22
Date: Sat, 29 Aug 2026 06:03:49 +0000
Message-ID: <557614.patch.7a8ce9247af4@nixpkgs.nixlore.dev>
In-Reply-To: <557614@nixpkgs.nixlore.dev>
References: <557614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557614/commits/7a8ce9247af4d5c8541b008591c9737636f872a7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/openssl/openssl/releases/tag/openssl-3.0.22
(cherry picked from commit 9075dd22368da78b118f95e6db917f3ba5a6a89f)
---
 pkgs/development/libraries/openssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/openssl/default.nix b/pkgs/development/libraries/openssl/default.nix
index 7b9a221cc2d1..63e9ecd6e87a 100644
--- a/pkgs/development/libraries/openssl/default.nix
+++ b/pkgs/development/libraries/openssl/default.nix
@@ -444,8 +444,8 @@ in
   };
 
   openssl_3 = common {
-    version = "3.0.21";
-    hash = "sha256-YX4pr45CH0ZklISkk35IxoXkf0ZIgWfJgviLxOwdUi8=";
+    version = "3.0.22";
+    hash = "sha256-Z+vKflDRc4MCgEVIZlNJIZW4PblfhVhwlwG7R7XB74E=";
 
     patches = [
       # Support for NIX_SSL_CERT_FILE, motivation:
