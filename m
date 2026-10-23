From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piped: 0-unstable-2026-09-11 -> 0-unstable-2026-12-01
Date: Fri, 23 Oct 2026 22:59:00 +0000
Message-ID: <578079.patch.94b79e3e16df@nixpkgs.nixlore.dev>
In-Reply-To: <578079@nixpkgs.nixlore.dev>
References: <578079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578079/commits/94b79e3e16df3e9668b5b186c48f7e62acc10a7b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 0f5344adcef4..63c3ed668ed9 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -12,13 +12,13 @@ let
 in
 buildNpmPackage rec {
   pname = "piped";
-  version = "0-unstable-2026-09-11";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromGitHub {
     owner = "TeamPiped";
     repo = "piped";
-    rev = "70453d1b5795d4acee90a33a2596a315ef72d961";
-    hash = "sha256-dDdTUgxJb3/WXCf4os8Q2KzSljBGPXqKq2zOeyuT7pk=";
+    rev = "6ac2c283dd92429ca4b2ec6ccf05ea9266b60d0a";
+    hash = "sha256-1Hh7f8c3sxhR2pdFkbHyKB1U6U/IIe4UgybTZXN6BWw=";
   };
 
   nativeBuildInputs = [ pnpm ];
