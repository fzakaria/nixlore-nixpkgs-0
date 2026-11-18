From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulky: 4.3 -> 4.4
Date: Wed, 18 Nov 2026 12:58:38 +0000
Message-ID: <589913.patch.177fc9972e32@nixpkgs.nixlore.dev>
In-Reply-To: <589913@nixpkgs.nixlore.dev>
References: <589913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589913/commits/177fc9972e32f0076a939bea90e058621f150545
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bu/bulky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
index 3b04752bb880..05e43b47dbb9 100644
--- a/pkgs/by-name/bu/bulky/package.nix
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bulky";
-  version = "4.3";
+  version = "4.4";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "bulky";
     tag = finalAttrs.version;
-    hash = "sha256-tEOB5K++yeDpGuV/HMVfB5XKq0O9U4OuaP3dsj2s2/Q=";
+    hash = "sha256-fDoR2hmo/Yqi1hbPRXoGt2JhKyk/+2netMqivWyp81Y=";
   };
 
   nativeBuildInputs = [
