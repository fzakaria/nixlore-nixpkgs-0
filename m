From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] polar-bookshelf1: 1.100.14 -> 1.100.13
Date: Sun, 21 Dec 2025 18:45:14 +0000
Message-ID: <473054.patch.b3bd72bfeaec@nixpkgs.nixlore.dev>
In-Reply-To: <473054@nixpkgs.nixlore.dev>
References: <473054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473054/commits/b3bd72bfeaecd6cddf2edf538504003eb86dafe0
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polar-bookshelf1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/polar-bookshelf1/package.nix b/pkgs/by-name/po/polar-bookshelf1/package.nix
index 5ea080a27dbb..3cb13af1e229 100644
--- a/pkgs/by-name/po/polar-bookshelf1/package.nix
+++ b/pkgs/by-name/po/polar-bookshelf1/package.nix
@@ -42,11 +42,11 @@
 
 stdenv.mkDerivation rec {
   pname = "polar-bookshelf1";
-  version = "1.100.14";
+  version = "1.100.13";
 
   src = fetchurl {
-    url = "https://github.com/burtonator/polar-bookshelf/releases/download/v${version}/polar-bookshelf-${version}-amd64.deb";
-    hash = "sha256-5xa+Nwu0p1x5DLn1GNI0HDt7GtBGoFQ/9qGTeq9uBgU=";
+    url = "mirror://sourceforge/polar-bookshelf.mirror/v${version}/polar-bookshelf-${version}-amd64.deb";
+    hash = "sha256-TeegAq3x8LZ01KEPIlP4lTGC0a9ilnf1xX/Dqci1wEQ=";
   };
 
   buildInputs = [
