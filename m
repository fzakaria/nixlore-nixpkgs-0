From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corsix-th: 0.70.1 -> 0.70.2
Date: Mon, 09 Nov 2026 20:05:40 +0000
Message-ID: <585668.patch.64f97d36d128@nixpkgs.nixlore.dev>
In-Reply-To: <585668@nixpkgs.nixlore.dev>
References: <585668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585668/commits/64f97d36d128b3a1e02236f7cd5a373b8e50d0da
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corsix-th/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index 6630a7482457..1a9d3aa0451b 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
-  version = "0.70.1";
+  version = "0.70.2";
 
   src = fetchFromGitHub {
     owner = "CorsixTH";
     repo = "CorsixTH";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-yS1SsmCyKOhYyCQxGcMImmYCe8Dv62FFMwAU/jQd2hI=";
+    hash = "sha256-GlCHqnWeF3/qf9ww09oz106X/9ENqUz4//k7PuQDqc0=";
   };
 
   patches = [
