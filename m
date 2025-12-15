From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] python3Packages.ossapi: update src.owner
Date: Mon, 15 Dec 2025 23:15:28 +0000
Message-ID: <471180.patch.3eab1f8ecfe4@nixpkgs.nixlore.dev>
In-Reply-To: <471180@nixpkgs.nixlore.dev>
References: <471180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471180/commits/3eab1f8ecfe481dfad9717b74dac92a9f5cc75bf
X-GitHub-Login: DieracDelta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/ossapi/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/ossapi/default.nix b/pkgs/development/python-modules/ossapi/default.nix
index 0869a8af0601..15d0053d42d9 100644
--- a/pkgs/development/python-modules/ossapi/default.nix
+++ b/pkgs/development/python-modules/ossapi/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "tybug";
+    owner = "Liam-DeVoe";
     repo = "ossapi";
     tag = "v${version}";
     hash = "sha256-sLzw/0RsA0PGxxQeVz4TGIpTMMlrZ0i4ZGolrz5S16E=";
@@ -44,8 +44,8 @@ buildPythonPackage rec {
 
   meta = {
     description = "Python wrapper for the osu! API";
-    homepage = "https://github.com/tybug/ossapi";
-    changelog = "https://github.com/tybug/ossapi/releases/tag/${src.tag}";
+    homepage = "https://github.com/Liam-DeVoe/ossapi";
+    changelog = "https://github.com/Liam-DeVoe/ossapi/releases/tag/${src.tag}";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [ wulpine ];
   };
