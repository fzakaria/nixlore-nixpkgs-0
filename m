From: "ccicnce113424" <ccicnce113424@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] firewalld: enable parallel building
Date: Wed, 07 Oct 2026 13:40:28 +0000
Message-ID: <571323.patch.0188d5ebada3@nixpkgs.nixlore.dev>
In-Reply-To: <571323@nixpkgs.nixlore.dev>
References: <571323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571323/commits/0188d5ebada361581ac31ca9a81c7f87d61c85a6
X-GitHub-Login: ccicnce113424
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/firewalld/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fi/firewalld/package.nix b/pkgs/by-name/fi/firewalld/package.nix
index 68f16b881f9e..7b3801d7d427 100644
--- a/pkgs/by-name/fi/firewalld/package.nix
+++ b/pkgs/by-name/fi/firewalld/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   __structuredAttrs = true;
   strictDeps = true;
+  enableParallelBuilding = true;
 
   src = fetchFromGitHub {
     owner = "firewalld";
