From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sslscan: 2.2.2 -> 2.2.3
Date: Fri, 18 Sep 2026 02:37:14 +0000
Message-ID: <564415.patch.2a819a031c4f@nixpkgs.nixlore.dev>
In-Reply-To: <564415@nixpkgs.nixlore.dev>
References: <564415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564415/commits/2a819a031c4fe8cc101e18e3ae7c3b954d1ea70b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ss/sslscan/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ss/sslscan/package.nix b/pkgs/by-name/ss/sslscan/package.nix
index 922d5c658483..d2b1bda52e03 100644
--- a/pkgs/by-name/ss/sslscan/package.nix
+++ b/pkgs/by-name/ss/sslscan/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sslscan";
-  version = "2.2.2";
+  version = "2.2.3";
 
   src = fetchFromGitHub {
     owner = "rbsec";
     repo = "sslscan";
     tag = finalAttrs.version;
-    hash = "sha256-qrd0NJS7M3nKFpAOpd8raGLrMj6PixTqiuus25lv+PA=";
+    hash = "sha256-kAVDTg5UGH/fV/UxSBg0x2iqDMKpj+hyMfSB+jNJHBU=";
   };
 
   buildInputs = [
