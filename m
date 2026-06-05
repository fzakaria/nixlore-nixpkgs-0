From: =?utf-8?q?David_Chocholat=C3=BD?= <chocholaty.david@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] rimsort: Remove weirdrock from maintainers
Date: Fri, 05 Jun 2026 10:12:33 +0000
Message-ID: <528328.patch.4e743f5acd95@nixpkgs.nixlore.dev>
In-Reply-To: <528328@nixpkgs.nixlore.dev>
References: <528328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528328/commits/4e743f5acd9576ca6cedf69a67f3af4033d176a3
X-GitHub-Login: Adda0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The request for removal: https://github.com/NixOS/nixpkgs/pull/528328#pullrequestreview-4527961416.
---
 pkgs/by-name/ri/rimsort/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ri/rimsort/package.nix b/pkgs/by-name/ri/rimsort/package.nix
index 32ff28d3467d..0f92d817252a 100644
--- a/pkgs/by-name/ri/rimsort/package.nix
+++ b/pkgs/by-name/ri/rimsort/package.nix
@@ -206,7 +206,6 @@ stdenv.mkDerivation (finalAttrs: {
     ];
     maintainers = with lib.maintainers; [
       adda
-      weirdrock
     ];
     mainProgram = "rimsort";
     # steamworksSrc is x86_64-linux only
