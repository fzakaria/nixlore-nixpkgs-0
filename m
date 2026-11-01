From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtox: 1.18.5 -> 1.18.6
Date: Sun, 01 Nov 2026 19:23:31 +0000
Message-ID: <581892.patch.0240f78d8b05@nixpkgs.nixlore.dev>
In-Reply-To: <581892@nixpkgs.nixlore.dev>
References: <581892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581892/commits/0240f78d8b0554db185c93797d71a92bba936c31
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qt/qtox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtox/package.nix b/pkgs/by-name/qt/qtox/package.nix
index c12e9427e961..818c0f9d704d 100644
--- a/pkgs/by-name/qt/qtox/package.nix
+++ b/pkgs/by-name/qt/qtox/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtox";
-  version = "1.18.5";
+  version = "1.18.6";
 
   src = fetchFromGitHub {
     owner = "TokTok";
     repo = "qTox";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-A+jHcvK/8aDTcKluaBKFgEQbxDhE3DdGu233nYLIgmc=";
+    hash = "sha256-6HYr4o2/sBSYIvJGFH1EZSrncG/xbWsXUWzNYMahjgY=";
   };
 
   buildInputs = [
