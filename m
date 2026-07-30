From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] pretix.plugins.servicefees: 1.15.0 -> 1.15.1
Date: Thu, 30 Jul 2026 21:39:07 +0000
Message-ID: <547559.patch.801357a6304e@nixpkgs.nixlore.dev>
In-Reply-To: <547559@nixpkgs.nixlore.dev>
References: <547559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547559/commits/801357a6304e58535b64ca3895ec350c7fab3f6f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-servicefees/compare/v1.15.0...v1.15.1
---
 pkgs/by-name/pr/pretix/plugins/servicefees/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
index b01f492ac804..4324eebff79c 100644
--- a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-servicefees";
-  version = "1.15.0";
+  version = "1.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-servicefees";
     tag = "v${version}";
-    hash = "sha256-oxuxlwNYJsuYj5zm2VYRMn8wz3vF92SzGxD8w3N7ZIM=";
+    hash = "sha256-gSxzZGokk498e9R8sPP3pVRkVvgjjHcvC8pxZFZHuU8=";
   };
 
   build-system = [
