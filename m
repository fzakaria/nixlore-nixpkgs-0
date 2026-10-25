From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pykoplenti: 1.5.0 -> 1.5.1
Date: Sun, 25 Oct 2026 15:18:24 +0000
Message-ID: <578851.patch.33f98d1e662a@nixpkgs.nixlore.dev>
In-Reply-To: <578851@nixpkgs.nixlore.dev>
References: <578851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578851/commits/33f98d1e662abe80638547045260a8f51ec72ebe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pykoplenti/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pykoplenti/default.nix b/pkgs/development/python-modules/pykoplenti/default.nix
index bfb63d93e269..2dfc5f05b40c 100644
--- a/pkgs/development/python-modules/pykoplenti/default.nix
+++ b/pkgs/development/python-modules/pykoplenti/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pykoplenti";
-  version = "1.5.0";
+  version = "1.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "stegm";
     repo = "pykoplenti";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Mwh6QOdsvf32U09ebleEKL7vt3xz8tjiftVVxKL/lO4=";
+    hash = "sha256-ykTM87YP5M839x4XmpcktLtuCRMo0dQzL2TK5OXDDzk=";
   };
 
   pythonRelaxDeps = [ "pydantic" ];
