From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.nbxmpp: 7.4.0 -> 7.5.0
Date: Wed, 04 Nov 2026 01:40:02 +0000
Message-ID: <582950.patch.bf2597327dd1@nixpkgs.nixlore.dev>
In-Reply-To: <582950@nixpkgs.nixlore.dev>
References: <582950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582950/commits/bf2597327dd19c72375fec08189a3fcb2bdaf7e4
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nbxmpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index f3600eaf5e8e..53385ed0fc0f 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nbxmpp";
-  version = "7.4.0";
+  version = "7.5.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "gajim";
     repo = "python-nbxmpp";
     tag = finalAttrs.version;
-    hash = "sha256-Xg2RFEUbvshVDjWftnAx4nbOor1q8naeG2vvukDFwHY=";
+    hash = "sha256-54zGqqY8LE39V0nuKqam6131SL+hOLKpeDlhzG2Vr9I=";
   };
 
   nativeBuildInputs = [
