From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ctranslate2: fix __structuredAttrs typo
Date: Sat, 28 Nov 2026 23:52:38 +0000
Message-ID: <594793.patch.c5ad919e4113@nixpkgs.nixlore.dev>
In-Reply-To: <594793@nixpkgs.nixlore.dev>
References: <594793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594793/commits/c5ad919e411380e3c8a7bced586d8e31f121daac
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
(cherry picked from commit 7db0fa23cb6cc3253cff9fe66f71f74300c5f6dc)
---
 pkgs/by-name/ct/ctranslate2/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ct/ctranslate2/package.nix b/pkgs/by-name/ct/ctranslate2/package.nix
index 8da48378b547..ddd4bb90f2f1 100644
--- a/pkgs/by-name/ct/ctranslate2/package.nix
+++ b/pkgs/by-name/ct/ctranslate2/package.nix
@@ -54,7 +54,7 @@ stdenv'.mkDerivation (finalAttrs: {
   pname = "ctranslate2";
   version = "4.8.5";
 
-  __strutcturedAttrs = true;
+  __structuredAttrs = true;
   strictDeps = true;
 
   src = fetchFromGitHub {
