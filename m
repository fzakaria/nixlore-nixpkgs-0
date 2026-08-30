From: "tree-sapii" <144389458+tree-sapii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sharedown: update to electron v43
Date: Sun, 30 Aug 2026 13:43:18 +0000
Message-ID: <558034.patch.e495af23ddab@nixpkgs.nixlore.dev>
In-Reply-To: <558034@nixpkgs.nixlore.dev>
References: <558034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558034/commits/e495af23ddab7decbe47c7f195914b870d93d51f
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e217186189f4f312e341366cc65f50cdd9f7aade)
---
 pkgs/by-name/sh/sharedown/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sh/sharedown/package.nix b/pkgs/by-name/sh/sharedown/package.nix
index 952d1482e5a8..610bea901895 100644
--- a/pkgs/by-name/sh/sharedown/package.nix
+++ b/pkgs/by-name/sh/sharedown/package.nix
@@ -15,11 +15,11 @@
   libsecret,
   ffmpeg,
   yt-dlp,
-  electron_41,
+  electron_43,
   chromium,
 }:
 let
-  electron = electron_41;
+  electron = electron_43;
 in
 buildNpmPackage (finalAttrs: {
   pname = "Sharedown";
