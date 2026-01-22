From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dmidecode: split man & doc outputs
Date: Thu, 22 Jan 2026 11:50:29 +0000
Message-ID: <482652.patch.85a491178b62@nixpkgs.nixlore.dev>
In-Reply-To: <482652@nixpkgs.nixlore.dev>
References: <482652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482652/commits/85a491178b62f6f7c2137f809bfd124c999af637
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dm/dmidecode/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/dm/dmidecode/package.nix b/pkgs/by-name/dm/dmidecode/package.nix
index aa1ef9a3757f..bb57757bab80 100644
--- a/pkgs/by-name/dm/dmidecode/package.nix
+++ b/pkgs/by-name/dm/dmidecode/package.nix
@@ -17,6 +17,11 @@ stdenv.mkDerivation rec {
     "prefix=$(out)"
     "CC=${stdenv.cc.targetPrefix}cc"
   ];
+  outputs = [
+    "out"
+    "man"
+    "doc"
+  ];
 
   meta = {
     homepage = "https://www.nongnu.org/dmidecode/";
