From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inotify-tools: 4.26.270 -> 4.26.285
Date: Tue, 17 Nov 2026 21:12:29 +0000
Message-ID: <589638.patch.8f710872c8b2@nixpkgs.nixlore.dev>
In-Reply-To: <589638@nixpkgs.nixlore.dev>
References: <589638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589638/commits/8f710872c8b21f5cfb8bfbbbdb3619864bd33763
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes:
- https://github.com/inotify-tools/inotify-tools/releases/tag/4.26.285
- https://github.com/inotify-tools/inotify-tools/releases/tag/4.26.282
- https://github.com/inotify-tools/inotify-tools/releases/tag/4.26.279
- https://github.com/inotify-tools/inotify-tools/releases/tag/4.26.277
---
 pkgs/by-name/in/inotify-tools/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/inotify-tools/package.nix b/pkgs/by-name/in/inotify-tools/package.nix
index 35b3e3f2ee52..23758a021445 100644
--- a/pkgs/by-name/in/inotify-tools/package.nix
+++ b/pkgs/by-name/in/inotify-tools/package.nix
@@ -7,13 +7,13 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "inotify-tools";
-  version = "4.26.270";
+  version = "4.26.285";
 
   src = fetchFromGitHub {
     repo = "inotify-tools";
     owner = "inotify-tools";
     rev = finalAttrs.version;
-    hash = "sha256-89EMtoJgfL7mzTXs5G5u5dZ4wrFK3MyIQaI9gI8eUgU=";
+    hash = "sha256-uJcxNsKy10uyvhwiPHQKjYeEBOA+3LOGlzJeuiHDp/Q=";
   };
 
   cargoHash = "sha256-KPbnEx2QmHBHMpwrT6MJkjfKldWqEEfiLDiHlbiGMD4=";
