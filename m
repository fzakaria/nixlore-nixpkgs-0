From: "Ran" <jackocsmic@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] algol68g: 3.12.3 -> 3.13.4
Date: Mon, 02 Nov 2026 15:52:49 +0000
Message-ID: <582290.patch.ccdb03068d78@nixpkgs.nixlore.dev>
In-Reply-To: <582290@nixpkgs.nixlore.dev>
References: <582290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582290/commits/ccdb03068d7870b6c7f822dc001b0533157772e1
X-GitHub-Login: RanEigen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/algol68g/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/algol68g/package.nix b/pkgs/by-name/al/algol68g/package.nix
index 212b9c040114..7ace455d8fc3 100644
--- a/pkgs/by-name/al/algol68g/package.nix
+++ b/pkgs/by-name/al/algol68g/package.nix
@@ -15,11 +15,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "algol68g";
-  version = "3.12.3";
+  version = "3.13.4";
 
   src = fetchurl {
     url = "https://algol68genie.nl/algol68g-${finalAttrs.version}.tar.gz";
-    hash = "sha256-TS5m+Byi+5j4jiOuQbR159QERfNJsQiGNngtoyC9IrE=";
+    hash = "sha256-YldGzLCOb7/qH1JkAM8hBoqyrzT2tkdWzMION+TS1Pg=";
   };
 
   outputs = [
