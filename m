From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: 1.3.3 -> 1.4.0
Date: Fri, 09 Oct 2026 02:25:11 +0000
Message-ID: <571956.patch.ca177bd6c1a6@nixpkgs.nixlore.dev>
In-Reply-To: <571956@nixpkgs.nixlore.dev>
References: <571956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571956/commits/ca177bd6c1a65c68c9cec4be8559c4d35032c63f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
index b9e681ecdea6..788bc16b57e0 100644
--- a/pkgs/by-name/gi/gitpulsar/package.nix
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitpulsar";
-  version = "1.3.3";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage rec {
     owner = "ilshat-apps";
     repo = "gitpulsar";
     tag = "v${version}";
-    hash = "sha256-zjfrWmR5ZSldNPAkkE09s8XD3K9CarP169zqDERBuHM=";
+    hash = "sha256-+b6zpTw9m8VSTLeNIx02VBJVVosgmqAy69rnUaIUATY=";
   };
 
-  cargoHash = "sha256-84Sq3TeGqSPdztCKGsuluN+dQHMD0CsljuU/E0iw+TQ=";
+  cargoHash = "sha256-68YPufrOqhqfRWvrgz5MOqpfeSsynVyHy9gjlIIqdT0=";
 
   nativeBuildInputs = [
     pkg-config
