From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zxcvbn-c: 2.5 -> 2.6
Date: Wed, 30 Jul 2025 02:45:19 +0000
Message-ID: <429509.patch.c364bacdab32@nixpkgs.nixlore.dev>
In-Reply-To: <429509@nixpkgs.nixlore.dev>
References: <429509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429509/commits/c364bacdab322505731af2e6fa442c6517b8ca76
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zx/zxcvbn-c/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zx/zxcvbn-c/package.nix b/pkgs/by-name/zx/zxcvbn-c/package.nix
index 3fc9d2ae5090..d08f120cacbd 100644
--- a/pkgs/by-name/zx/zxcvbn-c/package.nix
+++ b/pkgs/by-name/zx/zxcvbn-c/package.nix
@@ -5,13 +5,13 @@
 }:
 stdenv.mkDerivation rec {
   pname = "zxcvbn-c";
-  version = "2.5";
+  version = "2.6";
 
   src = fetchFromGitHub {
     owner = "tsyrogit";
     repo = "zxcvbn-c";
     rev = "v${version}";
-    sha256 = "sha256-RKqbv0iGkjS7Y7KikqglZ+AK1oiw4G1mB2Zg87tOlbI=";
+    sha256 = "sha256-/ATlpcx0XTtmzs6REA2YsnINKWz5xPNaetfhfyMuFP0=";
   };
 
   installPhase = ''
