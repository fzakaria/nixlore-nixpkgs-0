From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] extract-xiso: 202505152050 -> 202609111233
Date: Mon, 14 Sep 2026 01:23:19 +0000
Message-ID: <563054.patch.07282870194c@nixpkgs.nixlore.dev>
In-Reply-To: <563054@nixpkgs.nixlore.dev>
References: <563054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563054/commits/07282870194cee14cbfb9c8c89fcd0b153171788
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/extract-xiso/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ex/extract-xiso/package.nix b/pkgs/by-name/ex/extract-xiso/package.nix
index c8b6f4bea091..6b986ade2b56 100644
--- a/pkgs/by-name/ex/extract-xiso/package.nix
+++ b/pkgs/by-name/ex/extract-xiso/package.nix
@@ -7,13 +7,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "extract-xiso";
-  version = "202505152050";
+  version = "202609111233";
 
   src = fetchFromGitHub {
     owner = "XboxDev";
     repo = "extract-xiso";
     tag = "build-${finalAttrs.version}";
-    hash = "sha256-KZxnS63MhpmzwxCPFi+op5l/vM6P9GYc+SXmNFmEyc8=";
+    hash = "sha256-LvPSyCD8moyV3BLLuMWrXt83CIY/oNNGxoRLt836YIo=";
   };
 
   buildInputs = [ cmake ];
