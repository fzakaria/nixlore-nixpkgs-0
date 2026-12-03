From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.cronsim: 2.7 -> 2.9
Date: Thu, 03 Dec 2026 01:24:48 +0000
Message-ID: <596878.patch.39a14e7b3df2@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/39a14e7b3df24479d7961d25f0d7631d3a0c9f42
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/cuu508/cronsim/compare/2.7...2.9
---
 pkgs/development/python-modules/cronsim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cronsim/default.nix b/pkgs/development/python-modules/cronsim/default.nix
index 0aa4bd5d4f49..6747dd8ecf9e 100644
--- a/pkgs/development/python-modules/cronsim/default.nix
+++ b/pkgs/development/python-modules/cronsim/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "cronsim";
-  version = "2.7";
+  version = "2.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "cuu508";
     repo = "cronsim";
     tag = finalAttrs.version;
-    hash = "sha256-9TextQcZAX5Ri6cc+Qd4T+u8XjxriqoTsy/9/G8XDAM=";
+    hash = "sha256-fM5abY5OBJ5DD3COoF+gVuLw4AS0bWhOuvKAp8ZHgUg=";
   };
 
   build-system = [ setuptools ];
