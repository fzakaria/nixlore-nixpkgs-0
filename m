From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.yaramod: refactor
Date: Thu, 27 Nov 2025 18:34:33 +0000
Message-ID: <465697.patch.f066a321c206@nixpkgs.nixlore.dev>
In-Reply-To: <465697@nixpkgs.nixlore.dev>
References: <465697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465697/commits/f066a321c2066834228e0903d7440626ead1f9e6
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yaramod/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/yaramod/default.nix b/pkgs/development/python-modules/yaramod/default.nix
index e94ce5996dae..011155f36b67 100644
--- a/pkgs/development/python-modules/yaramod/default.nix
+++ b/pkgs/development/python-modules/yaramod/default.nix
@@ -64,11 +64,11 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "yaramod" ];
 
-  meta = with lib; {
+  meta = {
     description = "Parsing of YARA rules into AST and building new rulesets in C++";
     homepage = "https://github.com/avast/yaramod";
-    changelog = "https://github.com/avast/yaramod/blob/v${version}/CHANGELOG.md";
-    license = licenses.mit;
-    maintainers = with maintainers; [ msm ];
+    changelog = "https://github.com/avast/yaramod/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ msm ];
   };
 }
