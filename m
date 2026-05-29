From: "Leona Maroni" <dev@leona.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] framework-tool: drop leonas maintainership
Date: Fri, 29 May 2026 18:52:18 +0000
Message-ID: <525675.patch.925fc1eda244@nixpkgs.nixlore.dev>
In-Reply-To: <525675@nixpkgs.nixlore.dev>
References: <525675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525675/commits/925fc1eda244a7c20cea41f4dda4197924c9fab7
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a working Framework Laptop anymore, so I have no way to
test changes.

(cherry picked from commit 94068096f8bf1f35089aeb56a3aa52b31d1ae9e3)
---
 pkgs/by-name/fr/framework-tool/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/fr/framework-tool/package.nix b/pkgs/by-name/fr/framework-tool/package.nix
index 388febf5c9a5..99ae2ebea242 100644
--- a/pkgs/by-name/fr/framework-tool/package.nix
+++ b/pkgs/by-name/fr/framework-tool/package.nix
@@ -29,7 +29,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     platforms = [ "x86_64-linux" ];
     maintainers = with lib.maintainers; [
       nickcao
-      leona
       kloenk
       johnazoidberg
     ];
