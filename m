From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.nbxmpp:_7.5.0_=E2=86=92_7.6.0?=
Date: Fri, 11 Dec 2026 05:26:13 +0000
Message-ID: <600631.patch.74fe25bcec77@nixpkgs.nixlore.dev>
In-Reply-To: <600631@nixpkgs.nixlore.dev>
References: <600631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600631/commits/74fe25bcec773e5c3324c17c0fe59d07c38afb4f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ff8db3a4e0ddce4581ef045f54204d06bef6e4bb)
---
 pkgs/development/python-modules/nbxmpp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nbxmpp/default.nix b/pkgs/development/python-modules/nbxmpp/default.nix
index 53385ed0fc0f..946019c3972a 100644
--- a/pkgs/development/python-modules/nbxmpp/default.nix
+++ b/pkgs/development/python-modules/nbxmpp/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "nbxmpp";
-  version = "7.5.0";
+  version = "7.6.0";
   pyproject = true;
 
   src = fetchFromGitLab {
     owner = "gajim";
     repo = "python-nbxmpp";
     tag = finalAttrs.version;
-    hash = "sha256-54zGqqY8LE39V0nuKqam6131SL+hOLKpeDlhzG2Vr9I=";
+    hash = "sha256-sFVXwSi/BSMdvkqdF4PRQ9R2xictd/cxFza1CYd8VIQ=";
   };
 
   nativeBuildInputs = [
