From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] sharedown: pin electron version
Date: Sun, 26 Jul 2026 14:23:02 +0000
Message-ID: <545971.patch.71c1f463176c@nixpkgs.nixlore.dev>
In-Reply-To: <545971@nixpkgs.nixlore.dev>
References: <545971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545971/commits/71c1f463176cd151af1ba20f7459a59e4709d416
X-GitHub-Login: teutat3s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sh/sharedown/package.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
index fedaa6db4cef..952d1482e5a8 100644
--- a/pkgs/by-name/sh/sharedown/package.nix
+++ b/pkgs/by-name/sh/sharedown/package.nix
@@ -15,10 +15,12 @@
   libsecret,
   ffmpeg,
   yt-dlp,
-  electron,
+  electron_41,
   chromium,
 }:
-
+let
+  electron = electron_41;
+in
 buildNpmPackage (finalAttrs: {
   pname = "Sharedown";
   version = "5.3.6-unstable-2025-12-16";
