From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] filterpath: set pname instead of name
Date: Fri, 23 Jan 2026 10:22:23 +0000
Message-ID: <483016.patch.dc9b84113bdb@nixpkgs.nixlore.dev>
In-Reply-To: <483016@nixpkgs.nixlore.dev>
References: <483016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483016/commits/dc9b84113bdb17f2675bce0febae8d6cd4b1980e
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/filterpath/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fi/filterpath/package.nix b/pkgs/by-name/fi/filterpath/package.nix
index 15fdd558162a..1061ff58400f 100644
--- a/pkgs/by-name/fi/filterpath/package.nix
+++ b/pkgs/by-name/fi/filterpath/package.nix
@@ -4,7 +4,7 @@
   lib,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  name = "filterpath";
+  pname = "filterpath";
   version = "1.0.4";
 
   src = fetchFromGitHub {
