From: "ABHILASH MADDINENI" <214151262+MrAbhi19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] netgen-vlsi: 1.5.323 -> 1.5.324
Date: Sun, 11 Oct 2026 10:29:45 +0000
Message-ID: <572763.patch.01efb3caeaf5@nixpkgs.nixlore.dev>
In-Reply-To: <572763@nixpkgs.nixlore.dev>
References: <572763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572763/commits/01efb3caeaf514fb604cde67c6c8a81495251b8b
X-GitHub-Login: MrAbhi19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ne/netgen-vlsi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ne/netgen-vlsi/package.nix b/pkgs/by-name/ne/netgen-vlsi/package.nix
index bad98953d464..6cf4ecd68528 100644
--- a/pkgs/by-name/ne/netgen-vlsi/package.nix
+++ b/pkgs/by-name/ne/netgen-vlsi/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "netgen";
-  version = "1.5.323";
+  version = "1.5.324";
 
   src = fetchFromGitHub {
     owner = "RTimothyEdwards";
     repo = "netgen";
     tag = finalAttrs.version;
-    hash = "sha256-L8DJdk5lkb/qh5GbZK9eDNq1eZPEQq4ZZsBQPDJcKJ0=";
+    hash = "sha256-CxM2NBrkPUaeWWczsh9h+09AbXBGSukntul/TYb355A=";
   };
 
   strictDeps = true;
