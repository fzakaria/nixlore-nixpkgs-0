From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uasiren: 0.0.1 -> 0.2.0
Date: Sun, 29 Nov 2026 01:18:09 +0000
Message-ID: <594830.patch.4647dbaa9d7b@nixpkgs.nixlore.dev>
In-Reply-To: <594830@nixpkgs.nixlore.dev>
References: <594830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594830/commits/4647dbaa9d7b02cc8ed9f5212769e0a9c1b50bb6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/uasiren/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/uasiren/default.nix b/pkgs/development/python-modules/uasiren/default.nix
index df40bc1c2805..35cf02e54c22 100644
--- a/pkgs/development/python-modules/uasiren/default.nix
+++ b/pkgs/development/python-modules/uasiren/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "uasiren";
-  version = "0.0.1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PaulAnnekov";
     repo = "uasiren";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-NHrnG5Vhz+JZgcTJyfIgGz0Ye+3dFVv2zLCCqw2++oM=";
+    hash = "sha256-/FBQgcbQxBZXKeMqvghP6+ESNirEKmkUGgphqipuVKY=";
   };
 
   build-system = [
