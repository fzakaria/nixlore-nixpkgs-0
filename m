From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pynndescent: 0.6.0 -> 0.7.0
Date: Tue, 03 Nov 2026 00:55:56 +0000
Message-ID: <582492.patch.9c76b52b5e4c@nixpkgs.nixlore.dev>
In-Reply-To: <582492@nixpkgs.nixlore.dev>
References: <582492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582492/commits/9c76b52b5e4c0464d8b8b04973a287665e6a6e32
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynndescent/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynndescent/default.nix b/pkgs/development/python-modules/pynndescent/default.nix
index 4be6ffb850da..936ff2572571 100644
--- a/pkgs/development/python-modules/pynndescent/default.nix
+++ b/pkgs/development/python-modules/pynndescent/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pynndescent";
-  version = "0.6.0";
+  version = "0.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "pynndescent";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-RfIbPPyx+Y7niuFrLjA02cUDHTSv9s5E4JiXv4ZBNEc=";
+    hash = "sha256-1mYBYnugMyHomNb4QAykClG6lDz9CxMSRceQ/GJwbek=";
   };
 
   build-system = [ setuptools ];
