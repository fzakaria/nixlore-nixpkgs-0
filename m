From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kajiki: 1.0.2 -> 1.0.3
Date: Mon, 30 Nov 2026 21:07:31 +0000
Message-ID: <595794.patch.cacc96a44f7d@nixpkgs.nixlore.dev>
In-Reply-To: <595794@nixpkgs.nixlore.dev>
References: <595794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595794/commits/cacc96a44f7d8e0e4c222b2976964a5c713d3e6b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kajiki/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/kajiki/default.nix b/pkgs/development/python-modules/kajiki/default.nix
index f2e6fcfb1e1c..56e26d52ac6b 100644
--- a/pkgs/development/python-modules/kajiki/default.nix
+++ b/pkgs/development/python-modules/kajiki/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "kajiki";
-  version = "1.0.2";
+  version = "1.0.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jackrosenthal";
     repo = "kajiki";
     tag = "v${version}";
-    hash = "sha256-bAgUMA9PlwsO7FRjwiKCsFffLWNU+Go1DToblmyWprk=";
+    hash = "sha256-aogkJAPpIGjiYSHZ1/7naJaF7saynqHKWprWdKpX6L0=";
   };
 
   propagatedBuildInputs = [ linetable ];
