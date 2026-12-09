From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sg-323: 1.2.0 -> 1.3.0
Date: Wed, 09 Dec 2026 20:53:43 +0000
Message-ID: <600015.patch.d0bd9d10aff6@nixpkgs.nixlore.dev>
In-Reply-To: <600015@nixpkgs.nixlore.dev>
References: <600015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600015/commits/d0bd9d10aff6ea6745a775a16f2fa3f2e51264ec
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sg/sg-323/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sg/sg-323/package.nix b/pkgs/by-name/sg/sg-323/package.nix
index dfb8506bdb0f..859da57e01f7 100644
--- a/pkgs/by-name/sg/sg-323/package.nix
+++ b/pkgs/by-name/sg/sg-323/package.nix
@@ -22,14 +22,14 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "SG-323";
-  version = "1.2.0";
+  version = "1.3.0";
 
   src = fetchFromGitHub {
     owner = "greyboxaudio";
     repo = "SG-323";
     tag = finalAttrs.version;
     fetchSubmodules = true;
-    hash = "sha256-rh39WakJbDjSJCE/RBAmJrSlJgR6sD5e8SNkbsFCdek=";
+    hash = "sha256-bmsoyZ445KQApNpoMMnf35yxKGBULhbTHYbIVK0lB7E=";
   };
 
   nativeBuildInputs = [
