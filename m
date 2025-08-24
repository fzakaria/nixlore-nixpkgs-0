From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pshash: 0.1.15.0 -> 0.1.15.1
Date: Sun, 24 Aug 2025 00:41:16 +0000
Message-ID: <436322.patch.fccf41895e14@nixpkgs.nixlore.dev>
In-Reply-To: <436322@nixpkgs.nixlore.dev>
References: <436322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436322/commits/fccf41895e14ce3bb6a6cacd5395d2c623f3100a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ps/pshash/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ps/pshash/package.nix b/pkgs/by-name/ps/pshash/package.nix
index d5fd1efe885e..34529b850165 100644
--- a/pkgs/by-name/ps/pshash/package.nix
+++ b/pkgs/by-name/ps/pshash/package.nix
@@ -5,12 +5,12 @@
 }:
 haskellPackages.mkDerivation rec {
   pname = "pshash";
-  version = "0.1.15.0";
+  version = "0.1.15.1";
   src = fetchFromGitHub {
     owner = "thornoar";
     repo = "pshash";
     tag = "v${version}";
-    hash = "sha256-i3jDt9ghA21OkkKjBk5a7Xok+ESskMPNA8WP+MUZxVk=";
+    hash = "sha256-Fqf5qg8TbtVxamXHzDMWJs52dRLhT09eakK71opDR/4=";
   };
 
   postPatch = ''
