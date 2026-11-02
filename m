From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lizard: 1.24.1 -> 1.24.3
Date: Mon, 02 Nov 2026 03:26:36 +0000
Message-ID: <582073.patch.24e6c722c344@nixpkgs.nixlore.dev>
In-Reply-To: <582073@nixpkgs.nixlore.dev>
References: <582073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582073/commits/24e6c722c344b9d50809d3d43d93b30e528cb49d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lizard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lizard/default.nix b/pkgs/development/python-modules/lizard/default.nix
index 145b063c40fe..02444461157d 100644
--- a/pkgs/development/python-modules/lizard/default.nix
+++ b/pkgs/development/python-modules/lizard/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lizard";
-  version = "1.24.1";
+  version = "1.24.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "terryyin";
     repo = "lizard";
     tag = finalAttrs.version;
-    hash = "sha256-vVnk/GMPiLwnFiRD8IA08u5zS2f85cTcbQTPUnc58f4=";
+    hash = "sha256-3TlIbG4xfV8aJB9oTYAcAEdGt0jgZhWbqkY1KOp2TRI=";
   };
 
   build-system = [ setuptools ];
