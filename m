From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bacpypes3: 0.0.110 -> 0.1.0
Date: Fri, 20 Nov 2026 13:48:23 +0000
Message-ID: <590866.patch.072c72c9e6ef@nixpkgs.nixlore.dev>
In-Reply-To: <590866@nixpkgs.nixlore.dev>
References: <590866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590866/commits/072c72c9e6ef2b144874b1cce8068bda93191a77
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bacpypes3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/bacpypes3/default.nix b/pkgs/development/python-modules/bacpypes3/default.nix
index 55ca13fda97d..f1366cf136b5 100644
--- a/pkgs/development/python-modules/bacpypes3/default.nix
+++ b/pkgs/development/python-modules/bacpypes3/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bacpypes3";
-  version = "0.0.110";
+  version = "0.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "JoelBender";
     repo = "bacpypes3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-dzZz3EYMbF1RNwANoKzKKwCezeX0tgD5dR3BQ2h4lTY=";
+    hash = "sha256-Tuy1AQg5HyFX1FzihvxlJqoFuhpeQ7+mHVIMzlnGOq8=";
   };
 
   build-system = [ hatchling ];
