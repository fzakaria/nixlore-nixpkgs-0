From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.64.3 -> 0.64.6
Date: Sat, 07 Nov 2026 11:12:39 +0000
Message-ID: <584386.patch.56785616157c@nixpkgs.nixlore.dev>
In-Reply-To: <584386@nixpkgs.nixlore.dev>
References: <584386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584386/commits/56785616157cb078c864b5a5dc5a721783aae9d7
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index 57c30c4a850c..cb67a14be403 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -10,13 +10,13 @@
 
 swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
-  version = "0.64.3";
+  version = "0.64.6";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = finalAttrs.version;
-    sha256 = "sha256-qNc2XEuZvVpi/KTv//ZIOCUo95WzePiKHximVE5SHLo=";
+    sha256 = "sha256-RQPQhEsyTCcd7coP1MMYsfeVp7XkH150t00PAyO+Qyg=";
   };
 
   nativeBuildInputs = [
