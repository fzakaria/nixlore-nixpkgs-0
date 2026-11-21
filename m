From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] corsix-th: 0.70.2 -> 0.70.3
Date: Sat, 21 Nov 2026 20:40:59 +0000
Message-ID: <591459.patch.e02008b55440@nixpkgs.nixlore.dev>
In-Reply-To: <591459@nixpkgs.nixlore.dev>
References: <591459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591459/commits/e02008b55440de44b7523d966ff8482083684d63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/corsix-th/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/corsix-th/package.nix b/pkgs/by-name/co/corsix-th/package.nix
index 1a9d3aa0451b..b14fe09d44b0 100644
--- a/pkgs/by-name/co/corsix-th/package.nix
+++ b/pkgs/by-name/co/corsix-th/package.nix
@@ -23,13 +23,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "corsix-th";
-  version = "0.70.2";
+  version = "0.70.3";
 
   src = fetchFromGitHub {
     owner = "CorsixTH";
     repo = "CorsixTH";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-GlCHqnWeF3/qf9ww09oz106X/9ENqUz4//k7PuQDqc0=";
+    hash = "sha256-Uo1kLbsSlV86Hws7r8PCDgcDI7cjUq6nDG9LscGUKtM=";
   };
 
   patches = [
