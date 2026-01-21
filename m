From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tig: add doc & man outputs
Date: Wed, 21 Jan 2026 11:03:27 +0000
Message-ID: <482245.patch.d3a7cc2747db@nixpkgs.nixlore.dev>
In-Reply-To: <482245@nixpkgs.nixlore.dev>
References: <482245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482245/commits/d3a7cc2747db41108a67f2a6f9f449cc8efd5bfd
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ti/tig/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ti/tig/package.nix b/pkgs/by-name/ti/tig/package.nix
index bae80381289d..360e5435f02f 100644
--- a/pkgs/by-name/ti/tig/package.nix
+++ b/pkgs/by-name/ti/tig/package.nix
@@ -77,6 +77,12 @@ stdenv.mkDerivation rec {
       --prefix PATH ':' "${git}/bin"
   '';
 
+  outputs = [
+    "out"
+    "doc"
+    "man"
+  ];
+
   meta = {
     homepage = "https://jonas.github.io/tig/";
     description = "Text-mode interface for git";
