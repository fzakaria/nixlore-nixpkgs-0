From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyanglianwater: 3.3.2 -> 3.3.3
Date: Tue, 27 Oct 2026 23:00:26 +0000
Message-ID: <579835.patch.0e04496dbf21@nixpkgs.nixlore.dev>
In-Reply-To: <579835@nixpkgs.nixlore.dev>
References: <579835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579835/commits/0e04496dbf2161e0bfb539f9426f9503c33bcd35
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyanglianwater/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyanglianwater/default.nix b/pkgs/development/python-modules/pyanglianwater/default.nix
index 2a782280099c..4dc058363270 100644
--- a/pkgs/development/python-modules/pyanglianwater/default.nix
+++ b/pkgs/development/python-modules/pyanglianwater/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "pyanglianwater";
-  version = "3.3.2";
+  version = "3.3.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pantherale0";
     repo = "pyanglianwater";
     tag = version;
-    hash = "sha256-mM+V6KFoCt4dWgwzb7DnJwJj6Yq5zhoGg8pze8TIjHs=";
+    hash = "sha256-3gkRk4zFYa6UdGueXsWaiuyZkRyk4QZyjhT8SvfYFsA=";
   };
 
   postPatch = ''
