From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.llm-lmstudio: 0.2.1 -> 0.3.1
Date: Mon, 09 Nov 2026 10:36:21 +0000
Message-ID: <585371.patch.ff2e0fbf7379@nixpkgs.nixlore.dev>
In-Reply-To: <585371@nixpkgs.nixlore.dev>
References: <585371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585371/commits/ff2e0fbf7379dd42ecccd2a23a102ecff67d69a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/llm-lmstudio/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/llm-lmstudio/default.nix b/pkgs/development/python-modules/llm-lmstudio/default.nix
index 5d4c745cce64..f761ac50bab4 100644
--- a/pkgs/development/python-modules/llm-lmstudio/default.nix
+++ b/pkgs/development/python-modules/llm-lmstudio/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "llm-lmstudio";
-  version = "0.2.1";
+  version = "0.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "llm-lmstudio";
     repo = "llm-lmstudio";
     rev = "v${version}";
-    hash = "sha256-dPrkvoVLDIk/JxUhvUUyjMzovH+Q/O13eTdA6qvdKxY=";
+    hash = "sha256-5tt5nHWwdOEqZDyU7/gETRp8OMVeRZ7Vzb9XF9Uy7Kg=";
   };
 
   build-system = [
