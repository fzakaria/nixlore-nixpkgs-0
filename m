From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.siphashc: 2.7 -> 2.8
Date: Thu, 13 Aug 2026 06:18:30 +0000
Message-ID: <552137.patch.7e2c4f2403f8@nixpkgs.nixlore.dev>
In-Reply-To: <552137@nixpkgs.nixlore.dev>
References: <552137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552137/commits/7e2c4f2403f818a9e87781c2d11086240cec47a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/siphashc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/siphashc/default.nix b/pkgs/development/python-modules/siphashc/default.nix
index 8e274550fb89..55ef3e92672e 100644
--- a/pkgs/development/python-modules/siphashc/default.nix
+++ b/pkgs/development/python-modules/siphashc/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "siphashc";
-  version = "2.7";
+  version = "2.8";
   pyproject = true;
   build-system = [ setuptools ];
 
@@ -16,7 +16,7 @@ buildPythonPackage (finalAttrs: {
     owner = "WeblateOrg";
     repo = "siphashc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Rj+0oIlGs2Xs2TTN0PIwcVUlTgd1AZITC8xBf/Hn31Q=";
+    hash = "sha256-ZlTBDsb8g04PJe7vQ5AJ0Ndp1CJsN+/R8kM6xA+EtFM=";
   };
 
   nativeCheckInputs = [ pytestCheckHook ];
