From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.pykefcontrol: fix treefmt ordering
Date: Sun, 12 Apr 2026 22:01:22 +0000
Message-ID: <509397.patch.d5d3ea732d8c@nixpkgs.nixlore.dev>
In-Reply-To: <509397@nixpkgs.nixlore.dev>
References: <509397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509397/commits/d5d3ea732d8ccf533c9498ff28b192871b7b9cfd
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 79984d3127b1..65d3fe3f06c2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14066,10 +14066,10 @@ self: super: with self; {
     inherit (pkgs.llvmPackages) openmp;
   };
 
-  pykefcontrol = callPackage ../development/python-modules/pykefcontrol { };
-
   pykeepass = callPackage ../development/python-modules/pykeepass { };
 
+  pykefcontrol = callPackage ../development/python-modules/pykefcontrol { };
+
   pykerberos = callPackage ../development/python-modules/pykerberos { krb5-c = pkgs.krb5; };
 
   pykeyatome = callPackage ../development/python-modules/pykeyatome { };
