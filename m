From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mpegdash: 0.4.0 -> 0.4.1
Date: Mon, 19 Jan 2026 16:27:38 +0000
Message-ID: <481682.patch.94a2d924a387@nixpkgs.nixlore.dev>
In-Reply-To: <481682@nixpkgs.nixlore.dev>
References: <481682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481682/commits/94a2d924a3875d2d194dfba666c8b35c6e8baedb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mpegdash/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mpegdash/default.nix b/pkgs/development/python-modules/mpegdash/default.nix
index 3480c4dcafd8..956dd5287c7b 100644
--- a/pkgs/development/python-modules/mpegdash/default.nix
+++ b/pkgs/development/python-modules/mpegdash/default.nix
@@ -7,14 +7,14 @@
 }:
 buildPythonPackage rec {
   pname = "mpegdash";
-  version = "0.4.0";
+  version = "0.4.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "sangwonl";
     repo = "python-mpegdash";
     rev = version;
-    hash = "sha256-eKtJ+QzeoMog5X1r1ix9vrmGTi/9KzdJiu80vrTX14I=";
+    hash = "sha256-WrsTxI6zdPCvzU4bW41kuPpR6B1DcDRUFDbAb9JZnK8=";
   };
 
   nativeBuildInputs = [ setuptools ];
