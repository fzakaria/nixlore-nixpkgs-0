From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_python3Packages.nbxmpp:_7.5.0_=E2=86=92_7.6.0?=
Date: Tue, 08 Dec 2026 05:27:40 +0000
Message-ID: <599068.patch.ff8db3a4e0dd@nixpkgs.nixlore.dev>
In-Reply-To: <599068@nixpkgs.nixlore.dev>
References: <599068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599068/commits/ff8db3a4e0ddce4581ef045f54204d06bef6e4bb
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
