From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edit: fix version
Date: Wed, 29 Jul 2026 22:53:48 +0000
Message-ID: <547240.patch.99a0153c8e3f@nixpkgs.nixlore.dev>
In-Reply-To: <547240@nixpkgs.nixlore.dev>
References: <547240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547240/commits/99a0153c8e3ff3d0a18d686ad6a3491e22b7e1c8
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edit/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edit/package.nix b/pkgs/by-name/ed/edit/package.nix
index 7fc5627cf9c3..294e939978af 100644
--- a/pkgs/by-name/ed/edit/package.nix
+++ b/pkgs/by-name/ed/edit/package.nix
@@ -12,7 +12,7 @@
 
 stdenv.mkDerivation {
   pname = "edit";
-  version = "unstable-2021-04-05";
+  version = "0-unstable-2021-04-05";
 
   src = fetchgit {
     url = "git://c9x.me/ed.git";
