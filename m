From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pytz: 2026.3.post1 -> 2026.5
Date: Sat, 24 Oct 2026 23:35:52 +0000
Message-ID: <578567.patch.0ee4d0bbd4b1@nixpkgs.nixlore.dev>
In-Reply-To: <578567@nixpkgs.nixlore.dev>
References: <578567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578567/commits/0ee4d0bbd4b1a6bed1665b58238ff0d3f818b9f0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://launchpad.net/pytz/+announcements
---
 pkgs/development/python-modules/pytz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytz/default.nix b/pkgs/development/python-modules/pytz/default.nix
index e964418374f9..8be2558b5c48 100644
--- a/pkgs/development/python-modules/pytz/default.nix
+++ b/pkgs/development/python-modules/pytz/default.nix
@@ -9,13 +9,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pytz";
-  version = "2026.3.post1";
+  version = "2026.5";
   pyproject = true;
 
   src = fetchPypi {
     pname = "pytz";
     inherit (finalAttrs) version;
-    hash = "sha256-IhHT/Pmnl9NAXKyWrH9h2A5qZE9yozCWBygv6KIBDF0=";
+    hash = "sha256-+iNyS5xIZUO5/1SjJ+51aayDreVLua/Q/BhnZiBAHIY=";
   };
 
   postPatch = ''
