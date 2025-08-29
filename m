From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aioshutil: 1.5 -> 1.6.a1
Date: Fri, 29 Aug 2025 10:26:05 +0000
Message-ID: <438212.patch.63ea0a74c76c@nixpkgs.nixlore.dev>
In-Reply-To: <438212@nixpkgs.nixlore.dev>
References: <438212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/438212/commits/63ea0a74c76c7c4a4bedcbdb84947f801efffc11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aioshutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioshutil/default.nix b/pkgs/development/python-modules/aioshutil/default.nix
index 9dda013dff72..1a982ce8f6d2 100644
--- a/pkgs/development/python-modules/aioshutil/default.nix
+++ b/pkgs/development/python-modules/aioshutil/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "aioshutil";
-  version = "1.5";
+  version = "1.6.a1";
   pyproject = true;
 
   disabled = pythonOlder "3.7";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "kumaraditya303";
     repo = "aioshutil";
     tag = "v${version}";
-    hash = "sha256-hSUNx43sIUPs4YfQ+H39FXTpj3oCMUqRzDdHX2OdRdE=";
+    hash = "sha256-KoKIlliWSbU8KY92SgFm4Wams87O22KVlE41q18Sk3I=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
