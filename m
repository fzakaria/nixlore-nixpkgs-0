From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gftools: 0.10.1 -> 0.10.4
Date: Sat, 17 Oct 2026 10:43:32 +0000
Message-ID: <575208.patch.75d396585fdc@nixpkgs.nixlore.dev>
In-Reply-To: <575208@nixpkgs.nixlore.dev>
References: <575208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575208/commits/75d396585fdcd0588c41d004927a3a211d084e73
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gftools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/gftools/default.nix b/pkgs/development/python-modules/gftools/default.nix
index aa7ba1c30878..b6f34a61b59d 100644
--- a/pkgs/development/python-modules/gftools/default.nix
+++ b/pkgs/development/python-modules/gftools/default.nix
@@ -60,7 +60,7 @@ let
 in
 buildPythonPackage rec {
   pname = "gftools";
-  version = "0.10.1";
+  version = "0.10.4";
   pyproject = true;
 
   __structuredAttrs = true;
@@ -69,7 +69,7 @@ buildPythonPackage rec {
     owner = "googlefonts";
     repo = "gftools";
     tag = "v${version}";
-    hash = "sha256-e37tuKa/uC6I0KwxSO2xz98pVVY2mLlJe0FsjHqL8xk=";
+    hash = "sha256-vy7OToJcTsTbCqOuaPxxoz0yL8CIMMFJSXLzeKD3ZY8=";
   };
 
   postPatch = ''
