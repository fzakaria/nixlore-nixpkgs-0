From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sstorytime: 1.0.0-unstable-2026-10-28 -> 1.0.0-unstable-2026-11-22
Date: Wed, 11 Nov 2026 09:43:40 +0000
Message-ID: <586646.patch.c56e9dcdb6f9@nixpkgs.nixlore.dev>
In-Reply-To: <586646@nixpkgs.nixlore.dev>
References: <586646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586646/commits/c56e9dcdb6f99f03d825ccec60b27329ec9fc81a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sstorytime/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ss/sstorytime/package.nix b/pkgs/by-name/ss/sstorytime/package.nix
index 987ad8213791..8fc98d644de6 100644
--- a/pkgs/by-name/ss/sstorytime/package.nix
+++ b/pkgs/by-name/ss/sstorytime/package.nix
@@ -12,15 +12,15 @@
 
 buildGoModule (finalAttrs: {
   pname = "sstorytime";
-  version = "1.0.0-unstable-2026-10-28";
+  version = "1.0.0-unstable-2026-11-22";
 
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "markburgess";
     repo = "SSTorytime";
-    rev = "4085237715c7b78eed8aeffcc25a64c9658b4aad";
-    hash = "sha256-98F/9jLF6KrF79kk76+Act8lGrBAbk2zEydIuK30Yw4=";
+    rev = "2a85ed46ebf8cd24271ce3e4629dc5a82211492e";
+    hash = "sha256-TEH+ZU+KG6A67QV+Gw1mwuSN5vMfTXVMrV9mqe+xDdE=";
   };
 
   vendorHash = "sha256-ow/UNzgtqtOfDx4/fa7z5pc7IFqWbEc3O5OfiW+j8kQ=";
