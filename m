From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gitpulsar: 1.3.2 -> 1.3.3
Date: Mon, 07 Sep 2026 18:48:56 +0000
Message-ID: <560987.patch.4e29a9d9e787@nixpkgs.nixlore.dev>
In-Reply-To: <560987@nixpkgs.nixlore.dev>
References: <560987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560987/commits/4e29a9d9e787a5ba93359cc4ac621e070e7c93e1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitpulsar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/gitpulsar/package.nix b/pkgs/by-name/gi/gitpulsar/package.nix
index 4c1c2c1e3260..b9e681ecdea6 100644
--- a/pkgs/by-name/gi/gitpulsar/package.nix
+++ b/pkgs/by-name/gi/gitpulsar/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "gitpulsar";
-  version = "1.3.2";
+  version = "1.3.3";
 
   __structuredAttrs = true;
 
@@ -24,10 +24,10 @@ rustPlatform.buildRustPackage rec {
     owner = "ilshat-apps";
     repo = "gitpulsar";
     tag = "v${version}";
-    hash = "sha256-ub+Ynrj4ywoqmwMUiOS3Vm7GTfW9XQm95CGC0tyjNVk=";
+    hash = "sha256-zjfrWmR5ZSldNPAkkE09s8XD3K9CarP169zqDERBuHM=";
   };
 
-  cargoHash = "sha256-cITAEueoahctN0I79WXIP8QiUjsOIE8wsY/Y9YBC/PU=";
+  cargoHash = "sha256-84Sq3TeGqSPdztCKGsuluN+dQHMD0CsljuU/E0iw+TQ=";
 
   nativeBuildInputs = [
     pkg-config
