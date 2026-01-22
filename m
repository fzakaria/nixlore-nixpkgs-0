From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruqola: use pname instead of name
Date: Thu, 22 Jan 2026 08:38:01 +0000
Message-ID: <482611.patch.dc0b3af0c278@nixpkgs.nixlore.dev>
In-Reply-To: <482611@nixpkgs.nixlore.dev>
References: <482611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482611/commits/dc0b3af0c278fdb6f335c70062294227850f5b5c
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/ruqola/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/ruqola/package.nix b/pkgs/by-name/ru/ruqola/package.nix
index 2a03a976669b..37b5cec331ed 100644
--- a/pkgs/by-name/ru/ruqola/package.nix
+++ b/pkgs/by-name/ru/ruqola/package.nix
@@ -10,7 +10,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "ruqola";
+  pname = "ruqola";
   version = "2.5.1";
 
   src = fetchFromGitLab {
