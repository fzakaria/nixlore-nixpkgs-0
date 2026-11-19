From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.schema-salad: unpin cachecontrol
Date: Thu, 19 Nov 2026 06:28:53 +0000
Message-ID: <590240.patch.bcfc739975d5@nixpkgs.nixlore.dev>
In-Reply-To: <590240@nixpkgs.nixlore.dev>
References: <590240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590240/commits/bcfc739975d510d45376e2a00ec3e9da91e482eb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/schema-salad/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/schema-salad/default.nix b/pkgs/development/python-modules/schema-salad/default.nix
index f812053e3a59..b85723085fa1 100644
--- a/pkgs/development/python-modules/schema-salad/default.nix
+++ b/pkgs/development/python-modules/schema-salad/default.nix
@@ -34,6 +34,10 @@ buildPythonPackage (finalAttrs: {
     hatchling
   ];
 
+  pythonRelaxDeps = [
+    "cachecontrol"
+  ];
+
   dependencies = [
     cachecontrol
     mistune
