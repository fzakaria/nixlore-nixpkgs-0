From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengrok: 1.14.21 -> 1.15.1
Date: Thu, 26 Nov 2026 09:40:09 +0000
Message-ID: <593515.patch.b993bd877a2e@nixpkgs.nixlore.dev>
In-Reply-To: <593515@nixpkgs.nixlore.dev>
References: <593515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593515/commits/b993bd877a2eb278ddb7a3336c0cbbebc94bda9b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengrok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opengrok/package.nix b/pkgs/by-name/op/opengrok/package.nix
index c0b96b95a0b9..77b06a8c10ba 100644
--- a/pkgs/by-name/op/opengrok/package.nix
+++ b/pkgs/by-name/op/opengrok/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "opengrok";
-  version = "1.14.21";
+  version = "1.15.1";
 
   # binary distribution
   src = fetchurl {
     url = "https://github.com/oracle/opengrok/releases/download/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-TVvCbt+iCjtlhi/vVvgm/kuQr78kM8qCWPk5DJPChGE=";
+    hash = "sha256-xJDKY8hxSYf/e2Jj84RZf6OJ/7NLSQkKJCvFR37J5LU=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
