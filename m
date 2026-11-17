From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nufmt: 0.1.6-unstable-2026-10-21 -> 0.1.6-unstable-2026-11-13
Date: Tue, 17 Nov 2026 15:39:13 +0000
Message-ID: <589561.patch.44be63b82438@nixpkgs.nixlore.dev>
In-Reply-To: <589561@nixpkgs.nixlore.dev>
References: <589561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589561/commits/44be63b8243847c2094ce11e7841d770a5f35657
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nu/nufmt/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/nu/nufmt/package.nix b/pkgs/by-name/nu/nufmt/package.nix
index d92632ed7bce..f30a4e9d30e8 100644
--- a/pkgs/by-name/nu/nufmt/package.nix
+++ b/pkgs/by-name/nu/nufmt/package.nix
@@ -7,13 +7,13 @@
 }:
 rustPlatform.buildRustPackage {
   pname = "nufmt";
-  version = "0.1.6-unstable-2026-10-21";
+  version = "0.1.6-unstable-2026-11-13";
 
   src = fetchFromGitHub {
     owner = "nushell";
     repo = "nufmt";
-    rev = "3dfd39c1499f065285052d0324541b8c26870e57";
-    hash = "sha256-FqGRnFFQDc7eY7NmQwMFL/zOqNpI03+0txNttXojjZk=";
+    rev = "13f2f8c3873ae73ba7e95e5e8fd4bdac6c019f5f";
+    hash = "sha256-q4rzrcjJnRq5cgpfZp1Ld6lr52TR7OMD0vB3zlJBekc=";
   };
 
   nativeBuildInputs = [
