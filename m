From: "Gerhard Schwanzer" <geri@sdf.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] freeipmi: 1.6.18 -> 1.6.19
Date: Sun, 06 Sep 2026 15:34:05 +0000
Message-ID: <560580.patch.b640d49fdac8@nixpkgs.nixlore.dev>
In-Reply-To: <560580@nixpkgs.nixlore.dev>
References: <560580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560580/commits/b640d49fdac8015a42351d1e7b4565f3efd68631
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://www.openwall.com/lists/oss-security/2026/08/28/5

(cherry picked from commit 58ce81ca2d8eeb2864ced2bdf59c7787aaba055c)

Assisted-by: pi coding agent / Mika (OpenAI gpt-5.6-sol)
---
 pkgs/by-name/fr/freeipmi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freeipmi/package.nix b/pkgs/by-name/fr/freeipmi/package.nix
index 90131d86d1ca..590fa84be642 100644
--- a/pkgs/by-name/fr/freeipmi/package.nix
+++ b/pkgs/by-name/fr/freeipmi/package.nix
@@ -10,12 +10,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.18";
+  version = "1.6.19";
   pname = "freeipmi";
 
   src = fetchurl {
     url = "mirror://gnu/freeipmi/freeipmi-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-gJiyOCADitCqOavw+aAS4kaD04TZ+R52CssqaLRl4P4=";
+    sha256 = "sha256-+Vwrc3l8SgNBpCp7PEPvtglUxBMNCCrTSP1A2lVLToU=";
   };
 
   postPatch = lib.optionalString stdenv.cc.isClang ''
