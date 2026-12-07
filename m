From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-mit: 6.6.1 -> 6.6.2
Date: Mon, 07 Dec 2026 15:00:04 +0000
Message-ID: <598791.patch.6b5830a280dc@nixpkgs.nixlore.dev>
In-Reply-To: <598791@nixpkgs.nixlore.dev>
References: <598791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598791/commits/6b5830a280dcd57b34c0e621bcf5da72a4c3b08c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-mit/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gi/git-mit/package.nix b/pkgs/by-name/gi/git-mit/package.nix
index 25368d20b46a..351e28163050 100644
--- a/pkgs/by-name/gi/git-mit/package.nix
+++ b/pkgs/by-name/gi/git-mit/package.nix
@@ -9,7 +9,7 @@
 }:
 
 let
-  version = "6.6.1";
+  version = "6.6.2";
 in
 rustPlatform.buildRustPackage {
   pname = "git-mit";
@@ -19,10 +19,10 @@ rustPlatform.buildRustPackage {
     owner = "PurpleBooth";
     repo = "git-mit";
     tag = "v${version}";
-    hash = "sha256-Lb4exaY036T7w6o8PIt/u+MEvqbSkWa17IY/4hhfv+E=";
+    hash = "sha256-EmHKYZIZO3nK5eS1eDzaWpDTC8akmJDpqDjazrlVJWA=";
   };
 
-  cargoHash = "sha256-72moNRf55TNAwOeXJGwxbv7HTtE4viyEP0V4uCf10SA=";
+  cargoHash = "sha256-juAVWK6O33YLNap0FYjZRTv5BJJ0mPOVlQMTVEC3elI=";
 
   nativeBuildInputs = [ pkg-config ];
 
