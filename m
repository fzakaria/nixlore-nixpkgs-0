From: "Justin Restivo" <justin@restivo.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ossapi: update src.owner
Date: Mon, 22 Dec 2025 15:33:41 +0000
Message-ID: <473330.patch.e5aa28c3b523@nixpkgs.nixlore.dev>
In-Reply-To: <473330@nixpkgs.nixlore.dev>
References: <473330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473330/commits/e5aa28c3b5234d77af46f52ed17e4969192638b0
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
