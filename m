From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] highscore-stella: 0-unstable-2026-01-02 -> 0-unstable-2026-01-27
Date: Fri, 30 Jan 2026 09:26:32 +0000
Message-ID: <485266.patch.48b180f31aab@nixpkgs.nixlore.dev>
In-Reply-To: <485266@nixpkgs.nixlore.dev>
References: <485266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485266/commits/48b180f31aab1dd393e7094e268a14a9a6ec7ed2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/highscore-stella/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/highscore-stella/package.nix b/pkgs/by-name/hi/highscore-stella/package.nix
index eeb0c9bc4d89..11d037fa431d 100644
--- a/pkgs/by-name/hi/highscore-stella/package.nix
+++ b/pkgs/by-name/hi/highscore-stella/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "highscore-stella";
-  version = "0-unstable-2026-01-02";
+  version = "0-unstable-2026-01-27";
 
   src = fetchFromGitHub {
     owner = "highscore-emu";
     repo = "stella";
-    rev = "a8d92c100e83ae2249c5b30afcaa4b4ed31fcc46";
-    hash = "sha256-QfKtAIMCqniF15vCuWKz/pwb0FuE6xDp6/rfeUWpMgQ=";
+    rev = "689e4325099fbc348a92be40237d94bba692aff4";
+    hash = "sha256-7+/qgWUiL/dzacuFmbQiAOO+R71rFas+Tf0kpZHOjgY=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/src/os/highscore";
