From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] minutor: 2.21.0 -> 26.1
Date: Wed, 18 Mar 2026 00:39:53 +0000
Message-ID: <500873.patch.0bcbaf8cc08c@nixpkgs.nixlore.dev>
In-Reply-To: <500873@nixpkgs.nixlore.dev>
References: <500873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500873/commits/0bcbaf8cc08c36b446f3bc7a2d13a7e7e7f9b06e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mi/minutor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mi/minutor/package.nix b/pkgs/by-name/mi/minutor/package.nix
index 1a49394b8721..4ad8953e1701 100644
--- a/pkgs/by-name/mi/minutor/package.nix
+++ b/pkgs/by-name/mi/minutor/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "minutor";
-  version = "2.21.0";
+  version = "26.1";
 
   src = fetchFromGitHub {
     owner = "mrkite";
     repo = "minutor";
     tag = finalAttrs.version;
-    sha256 = "0ldjnrk429ywf8cxdpjkam5k73s6fq7lvksandfn3xn7gl9np5rk";
+    sha256 = "sha256-jz+3G1/4+QlUTRBOFKaTWPSBbJRcWDzFWsG+dqVFMBg=";
   };
 
   preConfigure = ''
