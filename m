From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.186.0 -> 1.187.0
Date: Fri, 27 Nov 2026 09:32:58 +0000
Message-ID: <594041.patch.d5bfd6cee913@nixpkgs.nixlore.dev>
In-Reply-To: <594041@nixpkgs.nixlore.dev>
References: <594041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594041/commits/d5bfd6cee91302ddcd784d11f79a35b9ee735c6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.186.0...v1.187.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.187.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index 53f8987e92fd..bdc442b6c370 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.186.0";
+  version = "1.187.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8teaW5dA3IijX5iQtnfI6X0bHTEyVvZ606x5CqJgTsg=";
+    hash = "sha256-+NzXUOt5kSIFoq8iOhxxyDO+ZQ8RAjYb6h/IUpR8gUk=";
   };
 
   vendorHash = "sha256-zGtY8a1BFJ7IMlARovl59A+lzxbqO+NGCz5aZR/N2Hs=";
