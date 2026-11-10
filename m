From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] duplicity: 3.0.7 -> 3.2.2
Date: Tue, 10 Nov 2026 19:26:35 +0000
Message-ID: <586336.patch.149326e0f599@nixpkgs.nixlore.dev>
In-Reply-To: <586336@nixpkgs.nixlore.dev>
References: <586336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586336/commits/149326e0f59987e782aa1d135c977fb6bd717c56
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/du/duplicity/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/du/duplicity/package.nix b/pkgs/by-name/du/duplicity/package.nix
index 8455d16e7c58..4245cc323887 100644
--- a/pkgs/by-name/du/duplicity/package.nix
+++ b/pkgs/by-name/du/duplicity/package.nix
@@ -23,14 +23,14 @@
 let
   self = python3.pkgs.buildPythonApplication rec {
     pname = "duplicity";
-    version = "3.0.7";
+    version = "3.2.2";
     format = "setuptools";
 
     src = fetchFromGitLab {
       owner = "duplicity";
       repo = "duplicity";
       rev = "rel.${version}";
-      hash = "sha256-t2YFp/AuQ9xKZSPmNA/IuQYNOcnPO0l8xhXyLBKSuqA=";
+      hash = "sha256-1kQj2M9iUPozqGjwuEw95hNa5RGun/vj7i8Y5od+cVE=";
     };
 
     patches = [
@@ -106,6 +106,7 @@ let
       pexpect
       pytestCheckHook
       fasteners
+      pytest-xdist
     ]);
 
     # Prevent double wrapping, let the Python wrapper use the args in preFixup.
