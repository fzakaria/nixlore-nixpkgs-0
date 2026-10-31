From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hblock: 3.5.1 -> 3.5.2
Date: Sat, 31 Oct 2026 15:52:18 +0000
Message-ID: <581454.patch.86477addf888@nixpkgs.nixlore.dev>
In-Reply-To: <581454@nixpkgs.nixlore.dev>
References: <581454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581454/commits/86477addf888e6fb4c564dfaca52a0dbb93e34ea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hb/hblock/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hb/hblock/package.nix b/pkgs/by-name/hb/hblock/package.nix
index d03b5c45e32e..f69c6fc63f86 100644
--- a/pkgs/by-name/hb/hblock/package.nix
+++ b/pkgs/by-name/hb/hblock/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "hblock";
-  version = "3.5.1";
+  version = "3.5.2";
 
   src = fetchFromGitHub {
     owner = "hectorm";
     repo = "hblock";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-cke3MppQm8p8B9+5IcvCplw6CtyRbgq46wHqli7U77I=";
+    hash = "sha256-IfLyP6lHTSCH7mRNO+6QcOm2yIJmW9v/g6dEgjPwvEg=";
   };
 
   buildInputs = [
