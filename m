From: "Felix Singer" <felixsinger@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.python-jenkins: Drop setuptools dependency
Date: Wed, 05 Aug 2026 17:48:17 +0000
Message-ID: <549608.patch.a8c66f9011e8@nixpkgs.nixlore.dev>
In-Reply-To: <549608@nixpkgs.nixlore.dev>
References: <549608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549608/commits/a8c66f9011e8714ade1458b2ad44ab1b679acd4d
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

setuptools isn't used, so drop it.

Signed-off-by: Felix Singer <felixsinger@posteo.net>
---
 pkgs/development/python-modules/python-jenkins/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-jenkins/default.nix b/pkgs/development/python-modules/python-jenkins/default.nix
index 85ee49cea231..a2a41863d7be 100644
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
