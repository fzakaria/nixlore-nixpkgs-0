From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] commons-lang: 3.20.0 -> 3.22.0
Date: Mon, 05 Oct 2026 00:47:57 +0000
Message-ID: <570334.patch.6d26b5dda55b@nixpkgs.nixlore.dev>
In-Reply-To: <570334@nixpkgs.nixlore.dev>
References: <570334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570334/commits/6d26b5dda55b6686c80fe6a54d9d0a0c5571cde9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commons-lang/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/co/commons-lang/package.nix b/pkgs/by-name/co/commons-lang/package.nix
index 6bbb259df4a2..b034350748c3 100644
--- a/pkgs/by-name/co/commons-lang/package.nix
+++ b/pkgs/by-name/co/commons-lang/package.nix
@@ -5,12 +5,12 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "3.20.0";
+  version = "3.22.0";
   pname = "commons-lang";
 
   src = fetchurl {
     url = "mirror://apache/commons/lang/binaries/commons-lang3-${finalAttrs.version}-bin.tar.gz";
-    hash = "sha256-p3h128i3tofknZFM8Az3I3pUj0FjwqZFZbPamZ2LAk8=";
+    hash = "sha256-iqKXkQ0V7H7Cc6JxDqf8oEK6e2gteIzZeCNPx74fpZA=";
   };
 
   installPhase = ''
