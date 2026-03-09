From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.countryinfo: 1.0.0 -> 1.0.1
Date: Mon, 09 Mar 2026 06:01:13 +0000
Message-ID: <498136.patch.629034b0cd1b@nixpkgs.nixlore.dev>
In-Reply-To: <498136@nixpkgs.nixlore.dev>
References: <498136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498136/commits/629034b0cd1bf3b9e6857760dc0e0693184c8857
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/countryinfo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/countryinfo/default.nix b/pkgs/development/python-modules/countryinfo/default.nix
index 0db9aead3932..574e41ec04d7 100644
--- a/pkgs/development/python-modules/countryinfo/default.nix
+++ b/pkgs/development/python-modules/countryinfo/default.nix
@@ -9,14 +9,14 @@
 }:
 buildPythonPackage rec {
   pname = "countryinfo";
-  version = "1.0.0";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "porimol";
     repo = "countryinfo";
     tag = "v${version}";
-    hash = "sha256-Y4nJnjXg8raJx2f00DFMktdcWoLO09wqTFK6Fc8RKSI=";
+    hash = "sha256-PE9XiVH6XE+OSySL5Lo0MPWyIEX8xgeHQB7MttMfmz8=";
   };
 
   build-system = [ poetry-core ];
