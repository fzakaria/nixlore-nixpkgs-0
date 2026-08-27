From: "HigherOrderLogic" <73709188+HigherOrderLogic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.numpy-typing-compat: 20251206.2.4 -> 20260602.2.5
Date: Thu, 27 Aug 2026 04:15:06 +0000
Message-ID: <556908.patch.09f093721b93@nixpkgs.nixlore.dev>
In-Reply-To: <556908@nixpkgs.nixlore.dev>
References: <556908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556908/commits/09f093721b932e04cfdd02d2edcc3607050df8f0
X-GitHub-Login: HigherOrderLogic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/numpy-typing-compat/default.nix        | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/numpy-typing-compat/default.nix b/pkgs/development/python-modules/numpy-typing-compat/default.nix
index 0daef8cd3413..78747203953c 100644
--- a/pkgs/development/python-modules/numpy-typing-compat/default.nix
+++ b/pkgs/development/python-modules/numpy-typing-compat/default.nix
@@ -7,19 +7,15 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "numpy-typing-compat";
-  version = "20251206.2.4";
+  version = "20260602.2.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "numpy_typing_compat";
     version = finalAttrs.version;
-    hash = "sha256-WYgtI6r/BUolNtqAVkASzc4zSHZXvk15xZJbuHBfyrw=";
+    hash = "sha256-GIWmeOmiRWSDntXRcRwAMXNft95/C17YjVUOXUWo1Pk=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml --replace-fail "uv_build>=0.9,<0.10" "uv_build>=0.9,<=0.10"
-  '';
-
   build-system = [
     uv-build
   ];
