From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mitsubishi-comfort: 0.5.2 -> 0.6.0
Date: Sun, 20 Sep 2026 03:27:49 +0000
Message-ID: <565119.patch.601fd7a190c1@nixpkgs.nixlore.dev>
In-Reply-To: <565119@nixpkgs.nixlore.dev>
References: <565119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565119/commits/601fd7a190c170c41e30d03ead09a39f27d99637
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/mitsubishi-comfort/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mitsubishi-comfort/default.nix b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
index b11c15a724d5..41e53d51094f 100644
--- a/pkgs/development/python-modules/mitsubishi-comfort/default.nix
+++ b/pkgs/development/python-modules/mitsubishi-comfort/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "mitsubishi-comfort";
-  version = "0.5.2";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nikolairahimi";
     repo = "mitsubishi-comfort";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-pqqsAXD97I9VgftCOQIOA/Sx3wrbAe/ofSOVKql7sfE=";
+    hash = "sha256-QZ7beyrniBrqWJYZXL9GPe16FHxKlOi+actF7Yox84c=";
   };
 
   build-system = [ setuptools ];
