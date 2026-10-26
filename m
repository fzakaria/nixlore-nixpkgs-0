From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftformat: 0.63.1 -> 0.64.3
Date: Mon, 26 Oct 2026 21:25:25 +0000
Message-ID: <579398.patch.c883e8c2d0ce@nixpkgs.nixlore.dev>
In-Reply-To: <579398@nixpkgs.nixlore.dev>
References: <579398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579398/commits/c883e8c2d0cec49a812ac01b5b95d8bb1965a231
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swiftformat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swiftformat/package.nix b/pkgs/by-name/sw/swiftformat/package.nix
index 3bf901ddeaed..57c30c4a850c 100644
--- a/pkgs/by-name/sw/swiftformat/package.nix
+++ b/pkgs/by-name/sw/swiftformat/package.nix
@@ -10,13 +10,13 @@
 
 swift.stdenv.mkDerivation (finalAttrs: {
   pname = "swiftformat";
-  version = "0.63.1";
+  version = "0.64.3";
 
   src = fetchFromGitHub {
     owner = "nicklockwood";
     repo = "SwiftFormat";
     rev = finalAttrs.version;
-    sha256 = "sha256-NW/JESkyBziEVk59QRn3hnYBapSodB4cjttS8IIU9tg=";
+    sha256 = "sha256-qNc2XEuZvVpi/KTv//ZIOCUo95WzePiKHximVE5SHLo=";
   };
 
   nativeBuildInputs = [
