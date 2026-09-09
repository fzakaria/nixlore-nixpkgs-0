From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solaredge-web: 0.4.0 -> 0.5.0
Date: Wed, 09 Sep 2026 23:32:34 +0000
Message-ID: <561759.patch.fed2cd75b477@nixpkgs.nixlore.dev>
In-Reply-To: <561759@nixpkgs.nixlore.dev>
References: <561759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561759/commits/fed2cd75b477548e46ded135aa2c2557ffc93fbb
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/solaredge-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solaredge-web/default.nix b/pkgs/development/python-modules/solaredge-web/default.nix
index d9dcc55e0d81..0a92dd0b4dc9 100644
--- a/pkgs/development/python-modules/solaredge-web/default.nix
+++ b/pkgs/development/python-modules/solaredge-web/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "solaredge-web";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Solarlibs";
     repo = "solaredge-web";
     tag = "v${version}";
-    hash = "sha256-h+EQ7VMLi9dInuOH5ZWLBUVVTwhEAxbcoFQslhRRSKo=";
+    hash = "sha256-8XZN288QNJxXjIAGl6fD4wFaqWVxDw03GH56nfhTu2k=";
   };
 
   build-system = [ setuptools ];
