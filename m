From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tlaplus: 1.7.4 -> 1.8.0
Date: Tue, 08 Dec 2026 05:52:56 +0000
Message-ID: <599076.patch.6be6a89677f2@nixpkgs.nixlore.dev>
In-Reply-To: <599076@nixpkgs.nixlore.dev>
References: <599076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599076/commits/6be6a89677f22f2425ad924fc9a42cbd638f3c8a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tl/tlaplus/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tl/tlaplus/package.nix b/pkgs/by-name/tl/tlaplus/package.nix
index ac8c01557736..59ed224b9270 100644
--- a/pkgs/by-name/tl/tlaplus/package.nix
+++ b/pkgs/by-name/tl/tlaplus/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tlaplus";
-  version = "1.7.4";
+  version = "1.8.0";
 
   src = fetchurl {
     url = "https://github.com/tlaplus/tlaplus/releases/download/v${finalAttrs.version}/tla2tools.jar";
-    sha256 = "sha256-k2omIGHJFGlN/WaaVDviRXPEXVqg/yCouWsj0B4FDog=";
+    sha256 = "sha256-KNua77gjUbdGw9h8+rWKnIKucE68ye51RLeeaEYtbxs=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
