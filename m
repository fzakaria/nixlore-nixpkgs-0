From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.python-jenkins: Drop setuptools dependency
Date: Sat, 08 Aug 2026 19:08:01 +0000
Message-ID: <550563.patch.51f919c51677@nixpkgs.nixlore.dev>
In-Reply-To: <550563@nixpkgs.nixlore.dev>
References: <550563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550563/commits/51f919c51677cc550b7b8ea39b45a03a11e0de9c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools isn't used, so drop it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
(cherry picked from commit a8c66f9011e8714ade1458b2ad44ab1b679acd4d)
---
 pkgs/development/python-modules/python-jenkins/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index a5e622ff3647..370a54d0c569 100644
--- a/pkgs/development/python-modules/python-jenkins/default.nix
+++ b/pkgs/development/python-modules/python-jenkins/default.nix
@@ -6,7 +6,6 @@
   mock,
   pbr,
   pyyaml,
-  setuptools,
   six,
   multi-key-dict,
   testscenarios,
@@ -40,7 +39,6 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     pbr
     pyyaml
-    setuptools
     six
     multi-key-dict
     requests
