From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] audion: 0.2.1 -> 0.2.3
Date: Thu, 16 Apr 2026 09:20:51 +0000
Message-ID: <510539.patch.46bdcb753ab7@nixpkgs.nixlore.dev>
In-Reply-To: <510539@nixpkgs.nixlore.dev>
References: <510539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510539/commits/46bdcb753ab736e51881203cb9708eb860e321df
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/audiusGmbH/audion/compare/0.2.1...0.2.3

Changelog: https://github.com/audiusGmbH/audion/releases/tag/0.2.3
---
 pkgs/by-name/au/audion/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/audion/package.nix b/pkgs/by-name/au/audion/package.nix
index f37413b1b817..67fc4fb1436b 100644
--- a/pkgs/by-name/au/audion/package.nix
+++ b/pkgs/by-name/au/audion/package.nix
@@ -6,16 +6,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "audion";
-  version = "0.2.1";
+  version = "0.2.3";
 
   src = fetchFromGitHub {
     owner = "audiusGmbH";
     repo = "audion";
     tag = finalAttrs.version;
-    hash = "sha256-NtAzh7n5bJXMt73L+FJU3vuNoNgga3wYXdZ2TY8AjIA=";
+    hash = "sha256-r/ZJ9c2PEl8/AhMlsQaHkVQ9uv5R/qEW66rLSJRGxQk=";
   };
 
-  cargoHash = "sha256-kIrbHt6aAUgdF4Jx/aUOYpiBj1+pyFLCVak6R+JN2Ug=";
+  cargoHash = "sha256-f+O/McbMnufNERpZgb8K2CiTeTPXqnX+kJd57zQu474=";
 
   meta = {
     description = "Ping the host continuously and write results to a file";
