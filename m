From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] awk-language-server: use pname and not name
Date: Mon, 10 Aug 2026 09:18:06 +0000
Message-ID: <551066.patch.18e973b36d40@nixpkgs.nixlore.dev>
In-Reply-To: <551066@nixpkgs.nixlore.dev>
References: <551066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551066/commits/18e973b36d405966dd76df66b2dd786a738dd558
X-GitHub-Login: jopejoe1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/aw/awk-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/aw/awk-language-server/package.nix b/pkgs/by-name/aw/awk-language-server/package.nix
index 0d16e1e253aa..d0c861ef3ade 100644
--- a/pkgs/by-name/aw/awk-language-server/package.nix
+++ b/pkgs/by-name/aw/awk-language-server/package.nix
@@ -12,7 +12,7 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  name = "awk-language-server";
+  pname = "awk-language-server";
   version = "0.10.6";
 
   src = fetchFromGitHub {
