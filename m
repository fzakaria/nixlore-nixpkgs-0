From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/48] reticulum-go: remove redundant strictDeps
Date: Thu, 08 Oct 2026 18:33:34 +0000
Message-ID: <571819.patch.e7d617a284c1@nixpkgs.nixlore.dev>
In-Reply-To: <571819@nixpkgs.nixlore.dev>
References: <571819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571819/commits/e7d617a284c10cc80bbe9f8a290f848bf87fb349
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/reticulum-go/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/re/reticulum-go/package.nix b/pkgs/by-name/re/reticulum-go/package.nix
index 10738c4f7b59..adfe855a5f56 100644
--- a/pkgs/by-name/re/reticulum-go/package.nix
+++ b/pkgs/by-name/re/reticulum-go/package.nix
@@ -9,7 +9,6 @@
 buildGoModule (finalAttrs: {
   pname = "reticulum-go";
   version = "1.1.1";
-  strictDeps = true;
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
