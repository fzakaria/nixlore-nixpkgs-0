From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.colcon-output: 0.2.13 -> 0.2.14
Date: Wed, 01 Apr 2026 23:28:52 +0000
Message-ID: <505851.patch.0148dcfd9e1c@nixpkgs.nixlore.dev>
In-Reply-To: <505851@nixpkgs.nixlore.dev>
References: <505851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505851/commits/0148dcfd9e1cdb9d0177abbdae990056e1e7c264
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/colcon-output/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/colcon-output/default.nix b/pkgs/development/python-modules/colcon-output/default.nix
index 388b49c4bbda..7fb17299e7aa 100644
--- a/pkgs/development/python-modules/colcon-output/default.nix
+++ b/pkgs/development/python-modules/colcon-output/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "colcon-output";
-  version = "0.2.13";
+  version = "0.2.14";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "colcon";
     repo = "colcon-output";
     tag = version;
-    hash = "sha256-6HFpqGJMjQswKaGSUXVdzoKW677mdmy/PeEZFBCzaMU=";
+    hash = "sha256-Zt8ZG2SZAgS1iXMnu3b2dSoP9IzrwLwMUXVSJWqRV9w=";
   };
 
   build-system = [ setuptools ];
