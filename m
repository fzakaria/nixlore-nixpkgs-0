From: "Nathan Gill" <nathan.j.gill@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.qutip: 5.2.2 -> 5.2.3
Date: Sun, 01 Mar 2026 19:32:09 +0000
Message-ID: <495590.patch.2ec12f7d7bef@nixpkgs.nixlore.dev>
In-Reply-To: <495590@nixpkgs.nixlore.dev>
References: <495590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495590/commits/2ec12f7d7befad5fe6247afabe24a6a559939a2c
X-GitHub-Login: OldUser101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Bump `qutip` from 5.2.2 to 5.2.3
---
 pkgs/development/python-modules/qutip/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/qutip/default.nix b/pkgs/development/python-modules/qutip/default.nix
index 145a7410d8f3..c2c8a02600ba 100644
--- a/pkgs/development/python-modules/qutip/default.nix
+++ b/pkgs/development/python-modules/qutip/default.nix
@@ -28,14 +28,14 @@
 
 buildPythonPackage rec {
   pname = "qutip";
-  version = "5.2.2";
+  version = "5.2.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "qutip";
     repo = "qutip";
     tag = "v${version}";
-    hash = "sha256-Av6OVw3dwZUA13W+5kJ2EwGzIMhNn9lZwEsk5EKTbyk=";
+    hash = "sha256-y3yQf6rCjK0342WnUBieBmCLOWXjBAkxPe+G7TzZKio=";
   };
 
   postPatch =
