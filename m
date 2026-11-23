From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mariadb-galera: 26.4.27 -> 26.4.29
Date: Mon, 23 Nov 2026 12:03:23 +0000
Message-ID: <592091.patch.26398361810d@nixpkgs.nixlore.dev>
In-Reply-To: <592091@nixpkgs.nixlore.dev>
References: <592091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592091/commits/26398361810d66d4f26961c1f182bd283c785145
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mariadb-galera/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ma/mariadb-galera/package.nix b/pkgs/by-name/ma/mariadb-galera/package.nix
index fc3f2646583c..e67235b0cfc3 100644
--- a/pkgs/by-name/ma/mariadb-galera/package.nix
+++ b/pkgs/by-name/ma/mariadb-galera/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mariadb-galera";
-  version = "26.4.27";
+  version = "26.4.29";
 
   src = fetchFromGitHub {
     owner = "mariadb-corporation";
     repo = "galera";
     tag = "release_${finalAttrs.version}";
-    hash = "sha256-Z1UtNM7HPcbFMr35JVJZCxPl43ZQxy+eBkiQFoVmFhY=";
+    hash = "sha256-S9aLFGtZ3zKHbxWFK9BtCGjY9pscZqzFHS/tCIStevU=";
     fetchSubmodules = true;
   };
 
