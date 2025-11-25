From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/29] maintainers: drop geluk
Date: Tue, 25 Nov 2025 18:48:17 +0000
Message-ID: <465018.patch.420b511f356d@nixpkgs.nixlore.dev>
In-Reply-To: <465018@nixpkgs.nixlore.dev>
References: <465018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465018/commits/420b511f356dcdaab0ff62b5555712f4b493b7bd
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Inactive since 2023.
---
 maintainers/maintainer-list.nix                             | 6 ------
 .../development/python-modules/ansible-pylibssh/default.nix | 1 -
 pkgs/development/python-modules/expandvars/default.nix      | 1 -
 3 files changed, 8 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fbabf7f7895b..b67692ffdadd 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -9331,12 +9331,6 @@
     githubId = 34658064;
     name = "Grace Dinh";
   };
-  geluk = {
-    email = "johan+nix@geluk.io";
-    github = "geluk";
-    githubId = 1516985;
-    name = "Johan Geluk";
-  };
   genericnerdyusername = {
     name = "GenericNerdyUsername";
     email = "genericnerdyusername@proton.me";
diff --git a/pkgs/development/python-modules/ansible-pylibssh/default.nix b/pkgs/development/python-modules/ansible-pylibssh/default.nix
index 9ca0f8fefd12..a5f68ffe3cdf 100644
--- a/pkgs/development/python-modules/ansible-pylibssh/default.nix
+++ b/pkgs/development/python-modules/ansible-pylibssh/default.nix
@@ -47,6 +47,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/ansible/pylibssh";
     changelog = "https://github.com/ansible/pylibssh/releases/tag/v${version}";
     license = licenses.lgpl21Plus;
-    maintainers = with maintainers; [ geluk ];
   };
 }
diff --git a/pkgs/development/python-modules/expandvars/default.nix b/pkgs/development/python-modules/expandvars/default.nix
index 627093b5d5b1..63533d7f8a0c 100644
--- a/pkgs/development/python-modules/expandvars/default.nix
+++ b/pkgs/development/python-modules/expandvars/default.nix
@@ -33,6 +33,5 @@ buildPythonPackage rec {
     description = "Expand system variables Unix style";
     homepage = "https://github.com/sayanarijit/expandvars";
     license = licenses.mit;
-    maintainers = with maintainers; [ geluk ];
   };
 }
