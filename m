From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mendingwall: 0.3.9 -> 0.3.10
Date: Wed, 21 Oct 2026 20:32:16 +0000
Message-ID: <576990.patch.bf14981c4d8e@nixpkgs.nixlore.dev>
In-Reply-To: <576990@nixpkgs.nixlore.dev>
References: <576990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576990/commits/bf14981c4d8ed2326f7861a50ab5b9d188d0aefc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/mendingwall/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/mendingwall/package.nix b/pkgs/by-name/me/mendingwall/package.nix
index 58e634c0a50b..404c7d041786 100644
--- a/pkgs/by-name/me/mendingwall/package.nix
+++ b/pkgs/by-name/me/mendingwall/package.nix
@@ -17,13 +17,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mendingwall";
-  version = "0.3.9";
+  version = "0.3.10";
 
   src = fetchFromGitHub {
     owner = "lawmurray";
     repo = "mendingwall";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+p5fpop22zHmKZxoZBjTET2p+X/ulQyMMnZxiPLkZC0=";
+    hash = "sha256-rf9JNtUBR3LZPzaZ52UegymOCCXDDlBrKnb2xOHNdC4=";
   };
 
   strictDeps = true;
