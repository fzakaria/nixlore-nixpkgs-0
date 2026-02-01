From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quinze: set pname
Date: Sun, 01 Feb 2026 22:59:05 +0000
Message-ID: <486074.patch.d76207d56f26@nixpkgs.nixlore.dev>
In-Reply-To: <486074@nixpkgs.nixlore.dev>
References: <486074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486074/commits/d76207d56f26067216830665bf775647f7b1a04e
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qu/quinze/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/qu/quinze/package.nix b/pkgs/by-name/qu/quinze/package.nix
index 2f1c64d82cfa..56eee3e3f70b 100644
--- a/pkgs/by-name/qu/quinze/package.nix
+++ b/pkgs/by-name/qu/quinze/package.nix
@@ -5,7 +5,7 @@
 }:
 
 stdenvNoCC.mkDerivation {
-  name = "quinze";
+  pname = "quinze";
   version = "2018-09-22";
 
   src = fetchzip {
