From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.avwx-engine: 1.9.11 -> 1.9.12
Date: Mon, 30 Nov 2026 08:48:10 +0000
Message-ID: <595465.patch.e4d250e043e2@nixpkgs.nixlore.dev>
In-Reply-To: <595465@nixpkgs.nixlore.dev>
References: <595465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595465/commits/e4d250e043e2c768b43bdb5086fea7fa74414c36
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/avwx-rest/avwx-engine/compare/1.9.11...1.9.12

Changelog: https://github.com/avwx-rest/avwx-engine/blob/1.9.12/changelog.md
---
 pkgs/development/python-modules/avwx-engine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/avwx-engine/default.nix b/pkgs/development/python-modules/avwx-engine/default.nix
index d8011aed6e0e..020da623190b 100644
--- a/pkgs/development/python-modules/avwx-engine/default.nix
+++ b/pkgs/development/python-modules/avwx-engine/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "avwx-engine";
-  version = "1.9.11";
+  version = "1.9.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "avwx-rest";
     repo = "avwx-engine";
     tag = finalAttrs.version;
-    hash = "sha256-0YaVF8oNzuEDhWeICb3lNanYIMUV8jfIUDK6VZWDV48=";
+    hash = "sha256-cK9yro9nnmPg/jGqYh4mKHgDjXXDdEhB3d7TIiJlPsk=";
   };
 
   build-system = [ hatchling ];
