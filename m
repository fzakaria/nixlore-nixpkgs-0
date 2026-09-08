From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] opengrok: 1.14.17 -> 1.14.21
Date: Tue, 08 Sep 2026 17:13:21 +0000
Message-ID: <561332.patch.d5c90763c3bf@nixpkgs.nixlore.dev>
In-Reply-To: <561332@nixpkgs.nixlore.dev>
References: <561332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561332/commits/d5c90763c3bf12ba1fcda3791be53a5a0d6aa08a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/opengrok/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/op/opengrok/package.nix b/pkgs/by-name/op/opengrok/package.nix
index c7ff9db7bfde..c0b96b95a0b9 100644
--- a/pkgs/by-name/op/opengrok/package.nix
+++ b/pkgs/by-name/op/opengrok/package.nix
@@ -8,12 +8,12 @@
 
 stdenv.mkDerivation rec {
   pname = "opengrok";
-  version = "1.14.17";
+  version = "1.14.21";
 
   # binary distribution
   src = fetchurl {
     url = "https://github.com/oracle/opengrok/releases/download/${version}/${pname}-${version}.tar.gz";
-    hash = "sha256-ODgGr8/9qTv0Ru69GhhcAmi0adonwJgrnOs/B9rQYxQ=";
+    hash = "sha256-TVvCbt+iCjtlhi/vVvgm/kuQr78kM8qCWPk5DJPChGE=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
