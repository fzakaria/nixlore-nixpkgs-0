From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dcpomatic: 2.18.52 -> 2.18.53
Date: Mon, 07 Dec 2026 17:51:45 +0000
Message-ID: <598849.patch.e7b0bb107ef8@nixpkgs.nixlore.dev>
In-Reply-To: <598849@nixpkgs.nixlore.dev>
References: <598849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598849/commits/e7b0bb107ef812dccb6bd208db36e124f7b5ba6b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 48fd7308b5752e94a3562f0bc9b472c4ebc628b9)
---
 pkgs/by-name/dc/dcpomatic/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/dc/dcpomatic/package.nix b/pkgs/by-name/dc/dcpomatic/package.nix
index 72f72b575c7f..06f9bfe249c6 100644
--- a/pkgs/by-name/dc/dcpomatic/package.nix
+++ b/pkgs/by-name/dc/dcpomatic/package.nix
@@ -49,12 +49,12 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "dcpomatic";
-  version = "2.18.52";
+  version = "2.18.53";
 
   src = fetchgit {
     url = "https://git.carlh.net/git/dcpomatic";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-cO6DDtVpjOl9yzaP1YFvfFcIP5gg5LlVXxOMtQNBgwA=";
+    hash = "sha256-G+Rtun4Yd6rXa5XACl1WU54D5RMcIBNWgTYZeiV4cTI=";
   };
 
   nativeBuildInputs = [
