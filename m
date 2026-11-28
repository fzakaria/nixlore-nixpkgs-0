From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyeconet: 0.3.1 -> 0.3.2
Date: Sat, 28 Nov 2026 15:02:03 +0000
Message-ID: <594597.patch.36381a7a0339@nixpkgs.nixlore.dev>
In-Reply-To: <594597@nixpkgs.nixlore.dev>
References: <594597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594597/commits/36381a7a0339a5a744deadc2e5ba0fdb66dc62a5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeconet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyeconet/default.nix b/pkgs/development/python-modules/pyeconet/default.nix
index bb005514fbd5..ff1fe3d3dcb6 100644
--- a/pkgs/development/python-modules/pyeconet/default.nix
+++ b/pkgs/development/python-modules/pyeconet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyeconet";
-  version = "0.3.1";
+  version = "0.3.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "w1ll1am23";
     repo = "pyeconet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J3OkcYiq87MqKhezW2uxg7aY1qAkVgTeeakX7uWFdIY=";
+    hash = "sha256-bXE/TI1H1F/IOgEo2dGgTs1TdKyAKXQff0GVw6Ke1iU=";
   };
 
   build-system = [ setuptools ];
