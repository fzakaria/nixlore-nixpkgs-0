From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] leptonica: 1.87.0 -> 1.87.0-pre1
Date: Sun, 17 May 2026 07:01:00 +0000
Message-ID: <521172.patch.7736537b64f1@nixpkgs.nixlore.dev>
In-Reply-To: <521172@nixpkgs.nixlore.dev>
References: <521172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521172/commits/7736537b64f130634c345585f17135366b620bec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/leptonica/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/le/leptonica/package.nix b/pkgs/by-name/le/leptonica/package.nix
index 6eeb122be309..d7b524198cc8 100644
--- a/pkgs/by-name/le/leptonica/package.nix
+++ b/pkgs/by-name/le/leptonica/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "leptonica";
-  version = "1.87.0";
+  version = "1.87.0-pre1";
 
   src = fetchFromGitHub {
     owner = "DanBloomBerg";
     repo = "leptonica";
     rev = finalAttrs.version;
-    hash = "sha256-d67gxWmWN3WfSPuHrjpC+emLyQswJbKV7gzm7D4bpI0=";
+    hash = "sha256-AURgV1CINBv1OxUNoWUf7sr6K4j+Zm/qCyxUweBaiNQ=";
   };
 
   nativeBuildInputs = [
