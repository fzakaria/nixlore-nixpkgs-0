From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendingwall: 0.3.8 -> 0.3.9
Date: Mon, 14 Sep 2026 14:50:05 +0000
Message-ID: <563242.patch.89eee3d8990c@nixpkgs.nixlore.dev>
In-Reply-To: <563242@nixpkgs.nixlore.dev>
References: <563242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563242/commits/89eee3d8990c91c11033966d0aec455c620112be
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendingwall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendingwall/package.nix b/pkgs/by-name/me/mendingwall/package.nix
index 029face5d87e..58e634c0a50b 100644
--- a/pkgs/by-name/me/mendingwall/package.nix
+++ b/pkgs/by-name/me/mendingwall/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mendingwall";
-  version = "0.3.8";
+  version = "0.3.9";
 
   src = fetchFromGitHub {
     owner = "lawmurray";
     repo = "mendingwall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bt2DvbtwUaad5j2XpySA4KBfI4953tc1bHRuUUkS84M=";
+    hash = "sha256-+p5fpop22zHmKZxoZBjTET2p+X/ulQyMMnZxiPLkZC0=";
   };
 
   strictDeps = true;
