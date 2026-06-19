From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jbig2enc: 0.31 -> 0.32
Date: Fri, 19 Jun 2026 20:31:28 +0000
Message-ID: <533417.patch.b791b85ec13f@nixpkgs.nixlore.dev>
In-Reply-To: <533417@nixpkgs.nixlore.dev>
References: <533417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533417/commits/b791b85ec13f762eb8e4467618b9c08821962ab4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jb/jbig2enc/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/jb/jbig2enc/package.nix b/pkgs/by-name/jb/jbig2enc/package.nix
index 14990b26fe8b..4cec9b8424bd 100644
--- a/pkgs/by-name/jb/jbig2enc/package.nix
+++ b/pkgs/by-name/jb/jbig2enc/package.nix
@@ -16,13 +16,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "jbig2enc";
-  version = "0.31";
+  version = "0.32";
 
   src = fetchFromGitHub {
     owner = "agl";
     repo = "jbig2enc";
     rev = finalAttrs.version;
-    hash = "sha256-UafMDNEMr+8keSgIXBNxnhR24qRrx7F0+ShleF/G2AQ=";
+    hash = "sha256-tOyj5axPfsvlk33URUw90j6lJcG14No+ryAaa0B6Ni8=";
   };
 
   nativeBuildInputs = [
