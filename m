From: "Mauricio Collares" <mauricio@collares.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rankwidth: 0.9 -> 0.10
Date: Wed, 14 Jan 2026 13:00:50 +0000
Message-ID: <480032.patch.f13a5402fe6b@nixpkgs.nixlore.dev>
In-Reply-To: <480032@nixpkgs.nixlore.dev>
References: <480032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480032/commits/f13a5402fe6b49f9bdfd7c8e5f48bccc32924bff
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/rankwidth/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/rankwidth/package.nix b/pkgs/by-name/ra/rankwidth/package.nix
index 2ed82dea108e..7db3822a8760 100644
--- a/pkgs/by-name/ra/rankwidth/package.nix
+++ b/pkgs/by-name/ra/rankwidth/package.nix
@@ -6,11 +6,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rankwidth";
-  version = "0.9";
+  version = "0.10";
 
   src = fetchurl {
-    url = "mirror://sageupstream/rw/rw-${version}.tar.gz";
-    sha256 = "sha256-weA1Bv4lzfy0KMBR/Fay0q/7Wwb7o/LOdWYxRmvvtEE=";
+    url = "mirror://sourceforge/rankwidth/rw-${version}.tar.gz";
+    hash = "sha256-iajtNkiTrBtwq3ChUuPn2zzzSLtpCYqm27lpY535J9s=";
   };
 
   configureFlags = [
