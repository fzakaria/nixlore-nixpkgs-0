From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swappy: 1.5.1 -> 1.7.1
Date: Mon, 18 Aug 2025 02:25:37 +0000
Message-ID: <434615.patch.ddfe48e6b521@nixpkgs.nixlore.dev>
In-Reply-To: <434615@nixpkgs.nixlore.dev>
References: <434615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434615/commits/ddfe48e6b521d022b48fe88a192f40bcd0a80b6c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sw/swappy/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swappy/package.nix b/pkgs/by-name/sw/swappy/package.nix
index 71f07769e2b4..b2bf3b84d402 100644
--- a/pkgs/by-name/sw/swappy/package.nix
+++ b/pkgs/by-name/sw/swappy/package.nix
@@ -18,13 +18,13 @@
 
 stdenv.mkDerivation rec {
   pname = "swappy";
-  version = "1.5.1";
+  version = "1.7.1";
 
   src = fetchFromGitHub {
     owner = "jtheoof";
     repo = "swappy";
     rev = "v${version}";
-    hash = "sha256-/XPvy98Il4i8cDl9vH6f0/AZmiSqseSXnen7HfMqCDo=";
+    hash = "sha256-2BNnXtvliebTJAvoicsIEcGxJYnVp1wA8cv+dXr2vJY=";
   };
 
   nativeBuildInputs = [
