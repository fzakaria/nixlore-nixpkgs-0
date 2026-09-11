From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mikmod: 3.2.9 -> 3.2.10
Date: Fri, 11 Sep 2026 12:45:49 +0000
Message-ID: <562279.patch.616aeb2f1b7e@nixpkgs.nixlore.dev>
In-Reply-To: <562279@nixpkgs.nixlore.dev>
References: <562279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562279/commits/616aeb2f1b7e81ba1d1c97ea7fbcc6b9bae20572
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/mikmod/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/mikmod/package.nix b/pkgs/by-name/mi/mikmod/package.nix
index de06199d996e..9186ac26c450 100644
--- a/pkgs/by-name/mi/mikmod/package.nix
+++ b/pkgs/by-name/mi/mikmod/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mikmod";
-  version = "3.2.9";
+  version = "3.2.10";
 
   src = fetchurl {
     url = "mirror://sourceforge/mikmod/mikmod-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-IUwQqjAZgHoesmsscJWS9j28wAtymFqoak+3rDzYuQE=";
+    sha256 = "sha256-Rl6Z2J12Jgi30MChA6WO7GjIwormu9GWNUwTQz5A0go=";
   };
 
   buildInputs = [
