From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pymongo-search-utils: 0.3.0 -> 0.3.1
Date: Fri, 09 Oct 2026 09:01:10 +0000
Message-ID: <572061.patch.dd86019113fe@nixpkgs.nixlore.dev>
In-Reply-To: <572061@nixpkgs.nixlore.dev>
References: <572061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572061/commits/dd86019113fe8609631ff0ff68e23caa9513b87e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pymongo-search-utils/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pymongo-search-utils/default.nix b/pkgs/development/python-modules/pymongo-search-utils/default.nix
index a519075871b4..313f129f61de 100644
--- a/pkgs/development/python-modules/pymongo-search-utils/default.nix
+++ b/pkgs/development/python-modules/pymongo-search-utils/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "pymongo-search-utils";
-  version = "0.3.0";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mongodb-labs";
     repo = "pymongo-search-utils";
     tag = version;
-    hash = "sha256-2wfFYpkfVb5yrYnTSoqnCCuiq3PTgCuteBsI0cs0Bjg=";
+    hash = "sha256-zD0eNWN6B02yJdLHpMYp0I0Vgp4o4ijeDBDl8a8LjQs=";
   };
 
   build-system = [
