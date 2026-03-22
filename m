From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nano-syntax-highlighting: 2025.07.01 -> 2026.03.14
Date: Sun, 22 Mar 2026 11:08:49 +0000
Message-ID: <502175.patch.49b80be5a14f@nixpkgs.nixlore.dev>
In-Reply-To: <502175@nixpkgs.nixlore.dev>
References: <502175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502175/commits/49b80be5a14f4012cd3e6e0a52975e40219d0cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nano-syntax-highlighting/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nano-syntax-highlighting/package.nix b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
index e832ad117dad..bed650d0729e 100644
--- a/pkgs/by-name/na/nano-syntax-highlighting/package.nix
+++ b/pkgs/by-name/na/nano-syntax-highlighting/package.nix
@@ -10,13 +10,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: rec {
   pname = "nano-syntax-highlighting";
-  version = "2025.07.01";
+  version = "2026.03.14";
 
   src = fetchFromGitHub {
     owner = "galenguyer";
     repo = pname;
     tag = version;
-    hash = "sha256-+ydaxjF0CzARxyJU9h1Iq2Yj5JgtAd59sf9yH+PyavY=";
+    hash = "sha256-H0F57b8M+onhpVtvna03t919xk6+z/dJP37y9hcqfCY=";
   };
 
   dontBuild = true;
