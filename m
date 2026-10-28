From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xml2rfc: 3.34.1 -> 3.35.0
Date: Wed, 28 Oct 2026 09:50:44 +0000
Message-ID: <579990.patch.fdd4ee7b8a8c@nixpkgs.nixlore.dev>
In-Reply-To: <579990@nixpkgs.nixlore.dev>
References: <579990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579990/commits/fdd4ee7b8a8cb8038618b496a6841ae28113c431
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/xml2rfc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/xml2rfc/default.nix b/pkgs/development/python-modules/xml2rfc/default.nix
index 7a882ccbc29d..6b430d9ad8e6 100644
--- a/pkgs/development/python-modules/xml2rfc/default.nix
+++ b/pkgs/development/python-modules/xml2rfc/default.nix
@@ -25,14 +25,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "xml2rfc";
-  version = "3.34.1";
+  version = "3.35.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ietf-tools";
     repo = "xml2rfc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9rY99oSick9kQIDTZhdsprCussljctGW0HCeHkXiHug=";
+    hash = "sha256-H2k9MgIlqhs1CpAkn3Q+BYitodkkeS1zA0lMt1/toss=";
   };
 
   pythonRelaxDeps = [ "lxml" ];
