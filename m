From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uid_wrapper: 1.3.1 -> 1.3.2
Date: Fri, 25 Jul 2025 12:58:12 +0000
Message-ID: <428318.patch.c312fda7f492@nixpkgs.nixlore.dev>
In-Reply-To: <428318@nixpkgs.nixlore.dev>
References: <428318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428318/commits/c312fda7f492fc075d56889cc95a25990d4e6bee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ui/uid_wrapper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ui/uid_wrapper/package.nix b/pkgs/by-name/ui/uid_wrapper/package.nix
index c26c7b2e6007..1bfa6b1f8e34 100644
--- a/pkgs/by-name/ui/uid_wrapper/package.nix
+++ b/pkgs/by-name/ui/uid_wrapper/package.nix
@@ -8,11 +8,11 @@
 
 stdenv.mkDerivation rec {
   pname = "uid_wrapper";
-  version = "1.3.1";
+  version = "1.3.2";
 
   src = fetchurl {
     url = "mirror://samba/cwrap/uid_wrapper-${version}.tar.gz";
-    sha256 = "sha256-9mB9hketooqW+rg8Sa1y/IPrbTiZHKJ7JJWzWP8Pbew=";
+    sha256 = "sha256-rkvzuPCnSPRwUxplBDazkYLIIX7pJpqcfpJcZDgKm9o=";
   };
 
   nativeBuildInputs = [
