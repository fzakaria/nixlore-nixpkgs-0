From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] python3Packages.genson: remove ununsed argument
Date: Thu, 23 Oct 2025 03:17:02 +0000
Message-ID: <454759.patch.a416b7175354@nixpkgs.nixlore.dev>
In-Reply-To: <454759@nixpkgs.nixlore.dev>
References: <454759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454759/commits/a416b7175354a57d4f1f2801ef3efa1cfeb0e213
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/genson/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/genson/default.nix b/pkgs/development/python-modules/genson/default.nix
index 40643f85e07b..c4febd74c4f3 100644
--- a/pkgs/development/python-modules/genson/default.nix
+++ b/pkgs/development/python-modules/genson/default.nix
@@ -1,6 +1,5 @@
 {
   buildPythonPackage,
-  coverage,
   fetchPypi,
   jsonschema,
   lib,
