From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2025-08-07 -> 0-unstable-2025-08-16
Date: Sun, 17 Aug 2025 18:17:39 +0000
Message-ID: <434521.patch.17ac1183abc4@nixpkgs.nixlore.dev>
In-Reply-To: <434521@nixpkgs.nixlore.dev>
References: <434521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434521/commits/17ac1183abc4b1867af385b6ee9810b50917dbd1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 4098917d46ff..18a81d81bd79 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -21,13 +21,13 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "attic";
-  version = "0-unstable-2025-08-07";
+  version = "0-unstable-2025-08-16";
 
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
-    rev = "687dd7d607824edf11bf33e3d91038467e7fad43";
-    hash = "sha256-swR4GCqp5LHYJQ7pdePBtsqYyiyy+ASfUvhAgou23KI=";
+    rev = "c1cfee9b63e48d9cee18e538ca32f1721078de91";
+    hash = "sha256-cKw1bfEwW+pQWsvzOAe0GfsSNXTSFS+5MYcZFQB5dFc=";
   };
 
   nativeBuildInputs = [
