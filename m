From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qovery-cli: 1.187.0 -> 1.189.0
Date: Fri, 27 Nov 2026 23:39:54 +0000
Message-ID: <594391.patch.3616ea46b7d0@nixpkgs.nixlore.dev>
In-Reply-To: <594391@nixpkgs.nixlore.dev>
References: <594391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594391/commits/3616ea46b7d0c4d288b7482e01cf7f4f1cf2df7c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Qovery/qovery-cli/compare/v1.187.0...v1.189.0

Changelog: https://github.com/Qovery/qovery-cli/releases/tag/v1.189.0
---
 pkgs/by-name/qo/qovery-cli/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qo/qovery-cli/package.nix b/pkgs/by-name/qo/qovery-cli/package.nix
index bdc442b6c370..c44d3b615576 100644
--- a/pkgs/by-name/qo/qovery-cli/package.nix
+++ b/pkgs/by-name/qo/qovery-cli/package.nix
@@ -10,13 +10,13 @@
 
 buildGo127Module (finalAttrs: {
   pname = "qovery-cli";
-  version = "1.187.0";
+  version = "1.189.0";
 
   src = fetchFromGitHub {
     owner = "Qovery";
     repo = "qovery-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+NzXUOt5kSIFoq8iOhxxyDO+ZQ8RAjYb6h/IUpR8gUk=";
+    hash = "sha256-4TCQX22N8jL3ts09TlNvGYlc5t6g1SfhiUXHZZJdPFs=";
   };
 
   vendorHash = "sha256-zGtY8a1BFJ7IMlARovl59A+lzxbqO+NGCz5aZR/N2Hs=";
