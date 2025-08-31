From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] qpoases: 3.2.1 -> 3.2.2
Date: Sun, 31 Aug 2025 17:04:35 +0000
Message-ID: <438962.patch.682e73d5ac7a@nixpkgs.nixlore.dev>
In-Reply-To: <438962@nixpkgs.nixlore.dev>
References: <438962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438962/commits/682e73d5ac7ae97da3ba2a0920071b75eacfc15b
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/coin-or/qpOASES/blob/releases/3.2.2/VERSIONS.txt
---
 pkgs/by-name/qp/qpoases/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qp/qpoases/package.nix b/pkgs/by-name/qp/qpoases/package.nix
index 5724b703f4e0..b77c8cc5fac8 100644
--- a/pkgs/by-name/qp/qpoases/package.nix
+++ b/pkgs/by-name/qp/qpoases/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qpoases";
-  version = "3.2.1";
+  version = "3.2.2";
 
   src = fetchFromGitHub {
     owner = "coin-or";
     repo = "qpOASES";
     tag = "releases/${finalAttrs.version}";
-    hash = "sha256-NWKwKYdXJD8lGorhTFWJmYeIhSCO00GHiYx+zHEJk0M=";
+    hash = "sha256-L6uBRXaPJZinIRTm+x+wnXmlVkSlWm4XMB5yX/wxg2A=";
   };
 
   nativeBuildInputs = [ cmake ];
