From: "Guilherme" <guilherme.prokisch@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] see-cat: use tag for fetchFromGitHub
Date: Sun, 15 Mar 2026 14:40:08 +0000
Message-ID: <500092.patch.d7917028d00b@nixpkgs.nixlore.dev>
In-Reply-To: <500092@nixpkgs.nixlore.dev>
References: <500092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500092/commits/d7917028d00b6bbcde0c60b8ba4a51b2b5f4a86c
X-GitHub-Login: guilhermeprokisch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/see-cat/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/se/see-cat/package.nix b/pkgs/by-name/se/see-cat/package.nix
index 624a9306914d..1d53f5334791 100644
--- a/pkgs/by-name/se/see-cat/package.nix
+++ b/pkgs/by-name/se/see-cat/package.nix
@@ -10,7 +10,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   src = fetchFromGitHub {
     owner = "guilhermeprokisch";
     repo = "see";
-    rev = "v${finalAttrs.version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-BlceC8XgKvSLOTKHlfQHxn0rhaFKL8rHqUcYBNntB5s=";
   };
 
