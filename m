From: "Robert Sliwinski" <r@sliwi.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] ansible: add maintainer robsliwi
Date: Thu, 07 Aug 2025 00:50:10 +0000
Message-ID: <431635.patch.a507f138e0c1@nixpkgs.nixlore.dev>
In-Reply-To: <431635@nixpkgs.nixlore.dev>
References: <431635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431635/commits/a507f138e0c1af617dab1a34a9262e5175bb1da1
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e04293de520624b91a2b23b637034d0c1ad762db)
---
 pkgs/development/python-modules/ansible/core.nix    | 1 +
 pkgs/development/python-modules/ansible/default.nix | 1 +
 2 files changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/ansible/core.nix b/pkgs/development/python-modules/ansible/core.nix
index c0c14d9fb3f0..aa8d8a850774 100644
--- a/pkgs/development/python-modules/ansible/core.nix
+++ b/pkgs/development/python-modules/ansible/core.nix
@@ -112,6 +112,7 @@ buildPythonPackage rec {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       HarisDotParis
+      robsliwi
     ];
   };
 }
diff --git a/pkgs/development/python-modules/ansible/default.nix b/pkgs/development/python-modules/ansible/default.nix
index cdadc3d9cea0..d66d8958aac1 100644
--- a/pkgs/development/python-modules/ansible/default.nix
+++ b/pkgs/development/python-modules/ansible/default.nix
@@ -101,6 +101,7 @@ buildPythonPackage {
     license = licenses.gpl3Plus;
     maintainers = with maintainers; [
       HarisDotParis
+      robsliwi
     ];
   };
 }
