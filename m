From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.color-operations: 0.2.0 -> 0.3.0
Date: Tue, 26 May 2026 06:16:18 +0000
Message-ID: <524330.patch.6c086fe2dfe5@nixpkgs.nixlore.dev>
In-Reply-To: <524330@nixpkgs.nixlore.dev>
References: <524330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524330/commits/6c086fe2dfe547742f7aedf17fb99ece6623b097
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/color-operations/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/color-operations/default.nix b/pkgs/development/python-modules/color-operations/default.nix
index d50282718c1f..3e57d0f2797b 100644
--- a/pkgs/development/python-modules/color-operations/default.nix
+++ b/pkgs/development/python-modules/color-operations/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage rec {
   pname = "color-operations";
-  version = "0.2.0";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vincentsarago";
     repo = "color-operations";
     tag = version;
-    hash = "sha256-LUO9PxrXCkFqyguvX4GT6vmlALMyfkDqXeGZAQG76vw=";
+    hash = "sha256-hDxbyhelsl/EvsesD4Rux5CQM86squ4gHevVK/UP8Y8=";
   };
 
   build-system = [
