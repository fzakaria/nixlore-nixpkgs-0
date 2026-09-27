From: "eljamm" <fedi.jamoussi@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.trakit: 0.3.0 -> 0.4.0
Date: Sun, 27 Sep 2026 10:19:54 +0000
Message-ID: <567423.patch.953e57752548@nixpkgs.nixlore.dev>
In-Reply-To: <567423@nixpkgs.nixlore.dev>
References: <567423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567423/commits/953e57752548365cdb049555f214ac0406480763
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ratoaq2/trakit/releases/tag/0.4.0
---
 pkgs/development/python-modules/trakit/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/trakit/default.nix b/pkgs/development/python-modules/trakit/default.nix
index 6478d300288a..c2029477d428 100644
--- a/pkgs/development/python-modules/trakit/default.nix
+++ b/pkgs/development/python-modules/trakit/default.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
 
   # build dependencies
-  poetry-core,
+  hatchling,
 
   # dependencies
   babelfish,
@@ -18,17 +18,17 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "trakit";
-  version = "0.3.0";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ratoaq2";
     repo = "trakit";
     tag = finalAttrs.version;
-    hash = "sha256-uKLuXkvyZWjCMx5MHlsTKvTJwHYYV+wnRyE+D8BtCC0=";
+    hash = "sha256-71Y9VLMgIhonJtX4vtj6eXj+2HW0J6fWCAcJZK75GQs=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     babelfish
