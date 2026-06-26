From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nano: remove pname substitution anti-pattern
Date: Fri, 26 Jun 2026 03:19:27 +0000
Message-ID: <535458.patch.41d769b35cfc@nixpkgs.nixlore.dev>
In-Reply-To: <535458@nixpkgs.nixlore.dev>
References: <535458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535458/commits/41d769b35cfc60ab72a1a671c965490e17b2dd2d
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d1700adc89d1ae68efe880a8a88f6735c3872680)
---
 pkgs/by-name/na/nano/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/na/nano/package.nix b/pkgs/by-name/na/nano/package.nix
index 2ab07429d9e6..2e68584027ee 100644
--- a/pkgs/by-name/na/nano/package.nix
+++ b/pkgs/by-name/na/nano/package.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
   version = "9.1";
 
   src = fetchurl {
-    url = "mirror://gnu/nano/${pname}-${version}.tar.xz";
+    url = "mirror://gnu/nano/nano-${version}.tar.xz";
     hash = "sha256-X0d2QnTLdTI0nOCqIOwQ8ejoUabp+j62aBLEPRltsEI=";
   };
 
