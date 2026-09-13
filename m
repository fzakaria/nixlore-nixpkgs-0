From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xml2rfc: 3.34.0 -> 3.34.1
Date: Sun, 13 Sep 2026 12:14:50 +0000
Message-ID: <562868.patch.7296f85eeffe@nixpkgs.nixlore.dev>
In-Reply-To: <562868@nixpkgs.nixlore.dev>
References: <562868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562868/commits/7296f85eeffe41f9a45186649f0f8e16de2b97e7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xml2rfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 48c1e8caeac8..7a882ccbc29d 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xml2rfc";
-  version = "3.34.0";
+  version = "3.34.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ietf-tools";
     repo = "xml2rfc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-O5S1jeNOa1Lrv1wJpqpexDjghFkEiQqI9tYGGlpbRi4=";
+    hash = "sha256-9rY99oSick9kQIDTZhdsprCussljctGW0HCeHkXiHug=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
