From: "Andrea Ciceri" <andrea.ciceri@autistici.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] mbelib: add aciceri to maintainers
Date: Wed, 08 Oct 2025 11:05:21 +0000
Message-ID: <449871.patch.071b66dd69df@nixpkgs.nixlore.dev>
In-Reply-To: <449871@nixpkgs.nixlore.dev>
References: <449871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449871/commits/071b66dd69df214ed86bdb099431775f1005bd9b
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mb/mbelib/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/mb/mbelib/package.nix b/pkgs/by-name/mb/mbelib/package.nix
index fd77443f4a98..9672719b2682 100644
--- a/pkgs/by-name/mb/mbelib/package.nix
+++ b/pkgs/by-name/mb/mbelib/package.nix
@@ -27,6 +27,6 @@ stdenv.mkDerivation rec {
     homepage = "https://github.com/szechyjs/mbelib";
     license = licenses.isc;
     platforms = platforms.unix;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.aciceri ];
   };
 }
