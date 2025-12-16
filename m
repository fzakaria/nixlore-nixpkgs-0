From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dar: 2.8.1 -> 2.8.2
Date: Tue, 16 Dec 2025 13:59:14 +0000
Message-ID: <471353.patch.d0ded1b8be74@nixpkgs.nixlore.dev>
In-Reply-To: <471353@nixpkgs.nixlore.dev>
References: <471353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471353/commits/d0ded1b8be74f43735e70142a0265bc7e3b89916
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/dar/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/da/dar/package.nix b/pkgs/by-name/da/dar/package.nix
index 24a292907151..11e61113beda 100644
--- a/pkgs/by-name/da/dar/package.nix
+++ b/pkgs/by-name/da/dar/package.nix
@@ -21,12 +21,12 @@
 }:
 
 stdenv.mkDerivation rec {
-  version = "2.8.1";
+  version = "2.8.2";
   pname = "dar";
 
   src = fetchzip {
     url = "mirror://sourceforge/dar/${pname}-${version}.tar.gz";
-    sha256 = "sha256-Fow1dIRugYjz0S4lxeW33k2Lt/+xS/HXBsXF5SvX4wU=";
+    sha256 = "sha256-x8WTJxpYzxvcN5Y6bAKE+JQ7n9dAbPkEosVnaFe2HoA=";
   };
 
   outputs = [
