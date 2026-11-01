From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.heatmiserv3: 2.0.6 -> 3.0.1
Date: Sun, 01 Nov 2026 21:34:51 +0000
Message-ID: <581948.patch.38a4184dc907@nixpkgs.nixlore.dev>
In-Reply-To: <581948@nixpkgs.nixlore.dev>
References: <581948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581948/commits/38a4184dc90793da315d544fe295e6673a3aeb7a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/heatmiserv3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/heatmiserv3/default.nix b/pkgs/development/python-modules/heatmiserv3/default.nix
index f498091e3b03..8930fd731546 100644
--- a/pkgs/development/python-modules/heatmiserv3/default.nix
+++ b/pkgs/development/python-modules/heatmiserv3/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "heatmiserv3";
-  version = "2.0.6";
+  version = "3.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "andylockran";
     repo = "heatmiserV3";
     tag = version;
-    hash = "sha256-mwzW52g3Uz7zxL9R5zePDyxMSramEiaiVm6VPlNyNts=";
+    hash = "sha256-crpiSlRSEZBmzsQabEuuJqPpFr/+FTykcZcbSVI2n1M=";
   };
 
   build-system = [ hatchling ];
