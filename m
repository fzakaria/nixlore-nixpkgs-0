From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] feroxbuster: fix changelog entry
Date: Sat, 11 Oct 2025 08:05:55 +0000
Message-ID: <450930.patch.a7321188660a@nixpkgs.nixlore.dev>
In-Reply-To: <450930@nixpkgs.nixlore.dev>
References: <450930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450930/commits/a7321188660a2d9b9e71140f4d8a43fb3a4797b2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/feroxbuster/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/feroxbuster/package.nix b/pkgs/by-name/fe/feroxbuster/package.nix
index fe7fdf08607c..0066b5c86ada 100644
--- a/pkgs/by-name/fe/feroxbuster/package.nix
+++ b/pkgs/by-name/fe/feroxbuster/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage rec {
   meta = with lib; {
     description = "Recursive content discovery tool";
     homepage = "https://github.com/epi052/feroxbuster";
-    changelog = "https://github.com/epi052/feroxbuster/releases/tag/v${src.tag}";
+    changelog = "https://github.com/epi052/feroxbuster/releases/tag/${src.tag}";
     license = licenses.mit;
     maintainers = with maintainers; [ fab ];
     platforms = platforms.unix;
