From: "Haris" <67912527+HarisDotParis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] ansible: add maintainer HarisDotParis
Date: Thu, 07 Aug 2025 00:50:09 +0000
Message-ID: <431635.patch.f19d268be0d9@nixpkgs.nixlore.dev>
In-Reply-To: <431635@nixpkgs.nixlore.dev>
References: <431635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431635/commits/f19d268be0d9786f8dfe14757a749a85c57ef6e9
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ansible: add maintainer HarisDotParis
(cherry picked from commit 257dab139a121fc8809e8ef840955c664868a7b8)
---
 pkgs/development/python-modules/ansible/core.nix    | 4 +++-
 pkgs/development/python-modules/ansible/default.nix | 4 +++-
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index 419353af3064..c0c14d9fb3f0 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -110,6 +110,8 @@ buildPythonPackage rec {
     description = "Radically simple IT automation";
     homepage = "https://www.ansible.com";
     license = licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [
+      HarisDotParis
+    ];
   };
 }
diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index dcd5e3adbc90..cdadc3d9cea0 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -99,6 +99,8 @@ buildPythonPackage {
     homepage = "https://www.ansible.com";
     changelog = "https://github.com/ansible-community/ansible-build-data/blob/${version}/${lib.versions.major version}/CHANGELOG-v${lib.versions.major version}.rst";
     license = licenses.gpl3Plus;
-    maintainers = [ ];
+    maintainers = with maintainers; [
+      HarisDotParis
+    ];
   };
 }
