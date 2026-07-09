From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamma-launcher: 3.0 -> 3.1
Date: Thu, 09 Jul 2026 03:10:34 +0000
Message-ID: <539807.patch.6ceb2b2ae3f5@nixpkgs.nixlore.dev>
In-Reply-To: <539807@nixpkgs.nixlore.dev>
References: <539807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539807/commits/6ceb2b2ae3f58a3ce269e4fbb7e0f1264c63cb8f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gamma-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gamma-launcher/package.nix b/pkgs/by-name/ga/gamma-launcher/package.nix
index 0f13de6e90f3..c0a29cdfd513 100644
--- a/pkgs/by-name/ga/gamma-launcher/package.nix
+++ b/pkgs/by-name/ga/gamma-launcher/package.nix
@@ -17,14 +17,14 @@ let
 in
 python3Packages.buildPythonApplication rec {
   pname = "gamma-launcher";
-  version = "3.0";
+  version = "3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Mord3rca";
     repo = "gamma-launcher";
     tag = "v${version}";
-    hash = "sha256-bvlNmpl2L9MAhZMyHwosXrypH1CQrSI1RQwo+sXO7/w=";
+    hash = "sha256-FLxJfP1fl3efRk9iAIAsMUrjQcUNa04GjiAKrYequF8=";
   };
 
   build-system = [ python3Packages.setuptools ];
