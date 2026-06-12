From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] slothy: 0.2.1 -> 0.2.2
Date: Fri, 12 Jun 2026 15:25:59 +0000
Message-ID: <531063.patch.8fed7958a5ec@nixpkgs.nixlore.dev>
In-Reply-To: <531063@nixpkgs.nixlore.dev>
References: <531063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531063/commits/8fed7958a5ecf9826810f7fcbf3e97b0dc5093da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/slothy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/slothy/default.nix b/pkgs/development/python-modules/slothy/default.nix
index fa35bc5d3ec0..15b740b22fd5 100644
--- a/pkgs/development/python-modules/slothy/default.nix
+++ b/pkgs/development/python-modules/slothy/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "slothy";
-  version = "0.2.1";
+  version = "0.2.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "slothy-optimizer";
     repo = "slothy";
     tag = version;
-    hash = "sha256-/xjOhf/Z4IQjrI05IfLWurZ0x0zTH97pr9F8dtEEsbA=";
+    hash = "sha256-pyES6ithBVAFSVdjsM61kp6eeEUxNsLs7jdekpX+YuA=";
   };
 
   build-system = [ setuptools ];
