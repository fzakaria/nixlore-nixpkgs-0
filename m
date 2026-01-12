From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ocamlPackages_latest.gen_js_api: 1.1.5 -> 1.1.6
Date: Mon, 12 Jan 2026 20:30:10 +0000
Message-ID: <479473.patch.8af17029fa9e@nixpkgs.nixlore.dev>
In-Reply-To: <479473@nixpkgs.nixlore.dev>
References: <479473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479473/commits/8af17029fa9e66ac62d98a5756a135d8d0352080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/gen_js_api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/ocaml-modules/gen_js_api/default.nix b/pkgs/development/ocaml-modules/gen_js_api/default.nix
index 0d7438949493..64fac6e22f36 100644
--- a/pkgs/development/ocaml-modules/gen_js_api/default.nix
+++ b/pkgs/development/ocaml-modules/gen_js_api/default.nix
@@ -11,13 +11,13 @@
 
 buildDunePackage rec {
   pname = "gen_js_api";
-  version = "1.1.5";
+  version = "1.1.6";
 
   src = fetchFromGitHub {
     owner = "LexiFi";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-baK+/y0s08hHC8/+P7RKOboFnALQpndxBMuhI1WKf2o=";
+    sha256 = "sha256-iGYv2stK4+qWiMUQN0xSa0yWZm6kkSQaQt/H3048OB8=";
   };
 
   minimalOCamlVersion = "4.11";
