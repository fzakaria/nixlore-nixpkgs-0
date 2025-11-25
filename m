From: "Aiden Schembri" <aidsch0605@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/24] removed comments
Date: Tue, 25 Nov 2025 18:48:51 +0000
Message-ID: <465019.patch.90d2a173271f@nixpkgs.nixlore.dev>
In-Reply-To: <465019@nixpkgs.nixlore.dev>
References: <465019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465019/commits/90d2a173271fb21cc6c137207807808474e0c9ad
X-GitHub-Login: schembriaiden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fl/fladder/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/by-name/fl/fladder/package.nix b/pkgs/by-name/fl/fladder/package.nix
index 85de2407cf0a..7d4ba17e10a1 100644
--- a/pkgs/by-name/fl/fladder/package.nix
+++ b/pkgs/by-name/fl/fladder/package.nix
@@ -51,9 +51,6 @@ flutter335.buildFlutterApplication {
   ];
 
   # Git dependencies from pubspec.lock.json
-  # These hashes will be filled in automatically during the build process
-  # When you first run nix-build, it will fail with the expected hash for each dependency
-  # Copy those hashes here to fix the build
   gitHashes =
     let
       # Most dependencies come from DonutWare/media-kit with shared hash
