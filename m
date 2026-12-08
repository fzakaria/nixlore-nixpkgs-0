From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyeconet: 0.3.2 -> 0.3.3
Date: Tue, 08 Dec 2026 08:53:09 +0000
Message-ID: <599124.patch.0dd1a825fb40@nixpkgs.nixlore.dev>
In-Reply-To: <599124@nixpkgs.nixlore.dev>
References: <599124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599124/commits/0dd1a825fb402913cbf9435556edf14eec3c1f33
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyeconet/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyeconet/default.nix b/pkgs/development/python-modules/pyeconet/default.nix
index ff1fe3d3dcb6..46738645d4d6 100644
--- a/pkgs/development/python-modules/pyeconet/default.nix
+++ b/pkgs/development/python-modules/pyeconet/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyeconet";
-  version = "0.3.2";
+  version = "0.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "w1ll1am23";
     repo = "pyeconet";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bXE/TI1H1F/IOgEo2dGgTs1TdKyAKXQff0GVw6Ke1iU=";
+    hash = "sha256-ip0hDzu37P7Jk+Dpcw08pt8t06ZGLOMGsudEXdbyBUI=";
   };
 
   build-system = [ setuptools ];
