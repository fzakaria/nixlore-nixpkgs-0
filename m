From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leptonica: 1.85.0 -> 1.87.0
Date: Mon, 22 Sep 2025 12:16:42 +0000
Message-ID: <445211.patch.31a42f9c0398@nixpkgs.nixlore.dev>
In-Reply-To: <445211@nixpkgs.nixlore.dev>
References: <445211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445211/commits/31a42f9c03985b025bbae91a6663d5ac548020ee
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leptonica/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leptonica/package.nix b/pkgs/by-name/le/leptonica/package.nix
index 90dd922ca451..6eeb122be309 100644
--- a/pkgs/by-name/le/leptonica/package.nix
+++ b/pkgs/by-name/le/leptonica/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leptonica";
-  version = "1.85.0";
+  version = "1.87.0";
 
   src = fetchFromGitHub {
     owner = "DanBloomBerg";
     repo = "leptonica";
     rev = finalAttrs.version;
-    hash = "sha256-meiSi0qL4i/KCMe5wsRK1/mbuRLHUb55DDOnxkrXZSs=";
+    hash = "sha256-d67gxWmWN3WfSPuHrjpC+emLyQswJbKV7gzm7D4bpI0=";
   };
 
   nativeBuildInputs = [
