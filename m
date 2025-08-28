From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] streamlit: 1.48.1 -> 1.49.0
Date: Thu, 28 Aug 2025 01:10:56 +0000
Message-ID: <437738.patch.ba67fdef7a92@nixpkgs.nixlore.dev>
In-Reply-To: <437738@nixpkgs.nixlore.dev>
References: <437738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437738/commits/ba67fdef7a925e39cc6a3abb5987cded698e85c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/streamlit/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/streamlit/default.nix b/pkgs/development/python-modules/streamlit/default.nix
index f31bfe6e060c..3ab85298e8d2 100644
--- a/pkgs/development/python-modules/streamlit/default.nix
+++ b/pkgs/development/python-modules/streamlit/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "streamlit";
-  version = "1.48.1";
+  version = "1.49.0";
   pyproject = true;
 
   disabled = pythonOlder "3.9";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-xuKp8kRxdGu+qlSiiPX9/G4rzzupqXU/3l1J7UJDkfE=";
+    hash = "sha256-IrSPkGVDWBZAUSnAPjZXJcxzdZ7RfA76kp1AtFMfi7A=";
   };
 
   build-system = [
