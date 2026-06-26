From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] socat: 1.8.1.1 -> 1.8.1.2
Date: Fri, 26 Jun 2026 18:18:22 +0000
Message-ID: <535758.patch.712d9330c972@nixpkgs.nixlore.dev>
In-Reply-To: <535758@nixpkgs.nixlore.dev>
References: <535758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535758/commits/712d9330c972cf6baac9626aea09536c585e8167
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: http://www.dest-unreach.org/socat/CHANGES
(cherry picked from commit 2a567867307bdff584db00ba93b9a6d320ad136b)
---
 pkgs/by-name/so/socat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/so/socat/package.nix b/pkgs/by-name/so/socat/package.nix
index 40f1308046a3..e4e6a23e58ed 100644
--- a/pkgs/by-name/so/socat/package.nix
+++ b/pkgs/by-name/so/socat/package.nix
@@ -11,11 +11,11 @@
 
 stdenv.mkDerivation rec {
   pname = "socat";
-  version = "1.8.1.1";
+  version = "1.8.1.2";
 
   src = fetchurl {
     url = "http://www.dest-unreach.org/socat/download/socat-${version}.tar.bz2";
-    hash = "sha256-Xrxja39CcFP5iAZpZSFlOmFMfgZGSRA1PL9U4jJ63Bs=";
+    hash = "sha256-Dht+rAxuPW+k1Vtjx/zd8D9KLqpZ+pOx8w3Cxz1Cqg0=";
   };
 
   postPatch = ''
