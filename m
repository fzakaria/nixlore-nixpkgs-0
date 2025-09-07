From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] attic-client: 0-unstable-2025-08-16 -> 0-unstable-2025-08-28
Date: Sun, 07 Sep 2025 08:37:38 +0000
Message-ID: <440846.patch.eb6df7e5a696@nixpkgs.nixlore.dev>
In-Reply-To: <440846@nixpkgs.nixlore.dev>
References: <440846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440846/commits/eb6df7e5a696e7b8692de6759ee82c91bc3ac4ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/at/attic-client/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/at/attic-client/package.nix b/pkgs/by-name/at/attic-client/package.nix
index 18a81d81bd79..52bc567c5da4 100644
--- a/pkgs/by-name/at/attic-client/package.nix
+++ b/pkgs/by-name/at/attic-client/package.nix
@@ -21,13 +21,13 @@ in
 
 rustPlatform.buildRustPackage {
   pname = "attic";
-  version = "0-unstable-2025-08-16";
+  version = "0-unstable-2025-08-28";
 
   src = fetchFromGitHub {
     owner = "zhaofengli";
     repo = "attic";
-    rev = "c1cfee9b63e48d9cee18e538ca32f1721078de91";
-    hash = "sha256-cKw1bfEwW+pQWsvzOAe0GfsSNXTSFS+5MYcZFQB5dFc=";
+    rev = "2524dd1c007bc7a0a9e9c863a1b02de8d54b319b";
+    hash = "sha256-S4SJDmVTtbcXaJkYrMFkcA5SDrpfRHlBbzwp6IRRPAw=";
   };
 
   nativeBuildInputs = [
