From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] piped: 0-unstable-2026-08-13 -> 0-unstable-2026-08-26
Date: Sun, 30 Aug 2026 23:19:15 +0000
Message-ID: <558191.patch.92f373ec0494@nixpkgs.nixlore.dev>
In-Reply-To: <558191@nixpkgs.nixlore.dev>
References: <558191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558191/commits/92f373ec0494002a08cff0939acbb6e9a145d583
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/piped/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pi/piped/package.nix b/pkgs/by-name/pi/piped/package.nix
index 343dd19e5939..4797f27d7cbc 100644
--- a/pkgs/by-name/pi/piped/package.nix
+++ b/pkgs/by-name/pi/piped/package.nix
@@ -12,13 +12,13 @@ let
 in
 buildNpmPackage rec {
   pname = "piped";
-  version = "0-unstable-2026-08-13";
+  version = "0-unstable-2026-08-26";
 
   src = fetchFromGitHub {
     owner = "TeamPiped";
     repo = "piped";
-    rev = "15f7e8a23b0f048e8110a449fa3720902ffed308";
-    hash = "sha256-zQqkF+MFDokN0DPBWfJfEhqaYzQkIGT/0ityYXMi5PM=";
+    rev = "e341724a3f5fe46d9f318e8acba207688f1045de";
+    hash = "sha256-hOZHr4r/1ITTr1vEWpZNU2erDDtvQ5nA02Y+8oaJvME=";
   };
 
   nativeBuildInputs = [ pnpm ];
