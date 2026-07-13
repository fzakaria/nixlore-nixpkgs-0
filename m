From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.autograd: 1.9.0 -> 1.9.1
Date: Mon, 13 Jul 2026 00:49:52 +0000
Message-ID: <541264.patch.6e762a2fd7f6@nixpkgs.nixlore.dev>
In-Reply-To: <541264@nixpkgs.nixlore.dev>
References: <541264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541264/commits/6e762a2fd7f6ad7dd8e98eb7174360bfe3697b80
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/autograd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/autograd/default.nix b/pkgs/development/python-modules/autograd/default.nix
index a67792111af7..e4d12808d10e 100644
--- a/pkgs/development/python-modules/autograd/default.nix
+++ b/pkgs/development/python-modules/autograd/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "autograd";
-  version = "1.9.0";
+  version = "1.9.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "HIPS";
     repo = "autograd";
     tag = "v${version}";
-    hash = "sha256-R9l+k4qkxlBW4z4ly0H5wfg4mX7kZv41hZlykMKKui0=";
+    hash = "sha256-2sMOrhtNmp1dahN9SLRaAPZgaAnHzeviGIcXT617YDA=";
   };
 
   postPatch = ''
