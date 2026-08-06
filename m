From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.miraie-ac: 1.1.1 -> 1.1.2
Date: Thu, 06 Aug 2026 10:49:48 +0000
Message-ID: <549837.patch.49c6c4d5da0a@nixpkgs.nixlore.dev>
In-Reply-To: <549837@nixpkgs.nixlore.dev>
References: <549837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549837/commits/49c6c4d5da0a4f4ccdb081695a3d0a883ab82204
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
