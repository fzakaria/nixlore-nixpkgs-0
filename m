From: "con-f-use" <con-f-use@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] devpi-ldap: remove pytest-flake8
Date: Thu, 26 Feb 2026 14:18:16 +0000
Message-ID: <494383.patch.ce34102151c5@nixpkgs.nixlore.dev>
In-Reply-To: <494383@nixpkgs.nixlore.dev>
References: <494383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494383/commits/ce34102151c570825caba734256f6d3db07f132e
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer needed and causes fresh breakage due to update in nixpkgs.
---
 pkgs/development/python-modules/devpi-ldap/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/devpi-ldap/default.nix b/pkgs/development/python-modules/devpi-ldap/default.nix
index ed788598d476..d5cb45aa8995 100644
--- a/pkgs/development/python-modules/devpi-ldap/default.nix
+++ b/pkgs/development/python-modules/devpi-ldap/default.nix
@@ -6,7 +6,6 @@
   ldap3,
   mock,
   pytest-cov-stub,
-  pytest-flake8,
   pytestCheckHook,
   pythonOlder,
   pythonAtLeast,
@@ -46,7 +45,6 @@ buildPythonPackage (finalAttrs: {
     devpi-server
     mock
     pytest-cov-stub
-    pytest-flake8
     pytestCheckHook
     webtest
   ];
