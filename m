From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-swiftclient: don't test coverage
Date: Mon, 16 Mar 2026 03:39:23 +0000
Message-ID: <500283.patch.dd9c42b77c19@nixpkgs.nixlore.dev>
In-Reply-To: <500283@nixpkgs.nixlore.dev>
References: <500283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500283/commits/dd9c42b77c1984c2f13adc5d39eaea94a9e69f2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-swiftclient/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-swiftclient/default.nix b/pkgs/development/python-modules/python-swiftclient/default.nix
index 72bea8934f72..de6d3f3cde01 100644
--- a/pkgs/development/python-modules/python-swiftclient/default.nix
+++ b/pkgs/development/python-modules/python-swiftclient/default.nix
@@ -13,7 +13,6 @@
   stestrCheckHook,
   versionCheckHook,
   hacking,
-  coverage,
   keystoneauth1,
   stestr,
   openstacksdk,
@@ -60,7 +59,6 @@ buildPythonPackage (finalAttrs: {
     stestrCheckHook
     openstacksdk
     hacking
-    coverage
     keystoneauth1
     stestr
     openstacksdk
