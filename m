From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] nix-search-cli: fix version date
Date: Fri, 07 Aug 2026 01:27:30 +0000
Message-ID: <550063.patch.9c87236887e0@nixpkgs.nixlore.dev>
In-Reply-To: <550063@nixpkgs.nixlore.dev>
References: <550063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550063/commits/9c87236887e049e5c35ce052e8e2105d8c15e693
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/peterldowns/nix-search-cli/commit/ab0d5156c1e3b383c250ff273639cd3dea6de2d9 was made at 2025-11-03
---
 pkgs/by-name/ni/nix-search-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nix-search-cli/package.nix b/pkgs/by-name/ni/nix-search-cli/package.nix
index 8a6ba783cb83..c961928fa19d 100644
--- a/pkgs/by-name/ni/nix-search-cli/package.nix
+++ b/pkgs/by-name/ni/nix-search-cli/package.nix
@@ -7,7 +7,7 @@
 
 buildGoModule {
   pname = "nix-search-cli";
-  version = "0.3-unstable-2025-12-03";
+  version = "0.3-unstable-2025-11-03";
 
   src = fetchFromGitHub {
     owner = "peterldowns";
