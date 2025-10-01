From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] pretix.plugins.servicefees: 1.14.1 -> 1.15.0
Date: Wed, 01 Oct 2025 01:25:14 +0000
Message-ID: <447623.patch.c22f55b78fe0@nixpkgs.nixlore.dev>
In-Reply-To: <447623@nixpkgs.nixlore.dev>
References: <447623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447623/commits/c22f55b78fe0d8a327ee9278aa55197c6a059e45
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/pretix/pretix-servicefees/compare/v1.14.1...v1.15.0
---
 pkgs/by-name/pr/pretix/plugins/servicefees/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
index 4a54e9b368fc..2a6d21f248cc 100644
--- a/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
+++ b/pkgs/by-name/pr/pretix/plugins/servicefees/package.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "pretix-servicefees";
-  version = "1.14.1";
+  version = "1.15.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pretix";
     repo = "pretix-servicefees";
     tag = "v${version}";
-    hash = "sha256-iceFpmuWlq4LnZpG57d4Fwx9bXJDGwx+ox58s8oxupU=";
+    hash = "sha256-oxuxlwNYJsuYj5zm2VYRMn8wz3vF92SzGxD8w3N7ZIM=";
   };
 
   build-system = [
