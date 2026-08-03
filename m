From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rhythmbox: 3.4.9 -> 3.5.1
Date: Mon, 03 Aug 2026 13:53:46 +0000
Message-ID: <548829.patch.53307c2d4e09@nixpkgs.nixlore.dev>
In-Reply-To: <548829@nixpkgs.nixlore.dev>
References: <548829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548829/commits/53307c2d4e096c052f1a2d14d52fbcb63187655e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rh/rhythmbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/rh/rhythmbox/package.nix b/pkgs/by-name/rh/rhythmbox/package.nix
index f0c4d30bbed3..66bf6833bec0 100644
--- a/pkgs/by-name/rh/rhythmbox/package.nix
+++ b/pkgs/by-name/rh/rhythmbox/package.nix
@@ -39,11 +39,11 @@
 
 stdenv.mkDerivation rec {
   pname = "rhythmbox";
-  version = "3.4.9";
+  version = "3.5.1";
 
   src = fetchurl {
     url = "mirror://gnome/sources/rhythmbox/${lib.versions.majorMinor version}/rhythmbox-${version}.tar.xz";
-    sha256 = "5CKRoY33oh/+azUr9z8F1+KYu04FvOWWf5jujO5ECPE=";
+    sha256 = "jufRcUSBlWAjtGQmTr4L1QIX1LRyscWzpiVP+NqSQJM=";
   };
 
   nativeBuildInputs = [
