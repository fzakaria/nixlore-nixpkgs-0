From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nestedtext: 3.7 -> 3.8
Date: Sun, 28 Dec 2025 02:49:55 +0000
Message-ID: <474706.patch.2881aa59c825@nixpkgs.nixlore.dev>
In-Reply-To: <474706@nixpkgs.nixlore.dev>
References: <474706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474706/commits/2881aa59c8259dcadceb26cb8d70de4c842eab7e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/nestedtext/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nestedtext/default.nix b/pkgs/development/python-modules/nestedtext/default.nix
index 2d9d7bf07be4..2d728c87690a 100644
--- a/pkgs/development/python-modules/nestedtext/default.nix
+++ b/pkgs/development/python-modules/nestedtext/default.nix
@@ -15,7 +15,7 @@
 
 buildPythonPackage rec {
   pname = "nestedtext";
-  version = "3.7";
+  version = "3.8";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -24,7 +24,7 @@ buildPythonPackage rec {
     owner = "KenKundert";
     repo = "nestedtext";
     tag = "v${version}";
-    hash = "sha256-lNqSmEmzuRGdXs/4mwKSh7yDGHnAykpIDIR+abbLCns=";
+    hash = "sha256-eg5Q11dl9ikGpNYx2Sd47MBPC9S4W2M6PpehFpowzdk=";
   };
 
   nativeBuildInputs = [ flit-core ];
