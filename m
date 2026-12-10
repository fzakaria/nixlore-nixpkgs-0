From: "alfarel" <alfarelcynthesis@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tauon: 1.14.0 -> 1.15.1
Date: Thu, 10 Dec 2026 17:48:12 +0000
Message-ID: <600440.patch.f234e1e1048f@nixpkgs.nixlore.dev>
In-Reply-To: <600440@nixpkgs.nixlore.dev>
References: <600440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600440/commits/f234e1e1048f0f1a55e6808b16df8dc24285eec3
X-GitHub-Login: alfarelcynthesis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tauon/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tauon/package.nix b/pkgs/by-name/ta/tauon/package.nix
index c21f238c3416..c0cfe6e218c8 100644
--- a/pkgs/by-name/ta/tauon/package.nix
+++ b/pkgs/by-name/ta/tauon/package.nix
@@ -33,12 +33,12 @@
   withDiscordRPC ? true,
 }:
 let
-  version = "14.0.0";
+  version = "15.1.1";
   src = fetchFromGitHub {
     owner = "Taiko2k";
     repo = "Tauon";
     tag = "v${version}";
-    hash = "sha256-IKPNXKVI1hDrl3uJEBqYu2HU4YewaP1L0tJ6bup3YG8=";
+    hash = "sha256-zBysTeFC/6m0PYu58P1OPt3cQkaLr+0BaWdUjqSUTKo=";
   };
 
   lrclib-solver = rustPlatform.buildRustPackage {
@@ -135,6 +135,7 @@ python3Packages.buildPythonApplication {
       setproctitle
       tidalapi
       unidecode
+      watchdog
       zeroconf
     ]
     ++ lib.optional withDiscordRPC pypresence
