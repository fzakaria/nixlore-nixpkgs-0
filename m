From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.miraie-ac: 1.1.1 -> 1.1.2
Date: Wed, 05 Aug 2026 17:38:27 +0000
Message-ID: <549606.patch.4d7a23aaff02@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/4d7a23aaff024511ff841a63ba5c32ae30eb7b6a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/rkzofficial/miraie-ac/releases
---
 pkgs/development/python-modules/miraie-ac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/miraie-ac/default.nix b/pkgs/development/python-modules/miraie-ac/default.nix
index 990535a947af..3df2d7dd1051 100644
--- a/pkgs/development/python-modules/miraie-ac/default.nix
+++ b/pkgs/development/python-modules/miraie-ac/default.nix
@@ -14,13 +14,13 @@
 
 buildPythonPackage rec {
   pname = "miraie-ac";
-  version = "1.1.1";
+  version = "1.1.2";
   pyproject = true;
 
   src = fetchPypi {
     inherit version;
     pname = "miraie_ac";
-    hash = "sha256-IiRDPz5IcD3Df+vw4YvR3zc0oThGjb7pBJfD4d98h/g=";
+    hash = "sha256-q4CXdJrNr9nhkY74eHllmRchrQx770vQJMqRtggxxlw=";
   };
 
   build-system = [ poetry-core ];
