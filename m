From: "Lauren" <lauren.pyne@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] github-actions: fix pull request detection logic
Date: Mon, 03 Aug 2026 10:26:42 +0000
Message-ID: <548756.patch.b62414de6b03@nixpkgs.nixlore.dev>
In-Reply-To: <548756@nixpkgs.nixlore.dev>
References: <548756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548756/commits/b62414de6b03269cd09a3fb42d3d3b7855263323
X-GitHub-Login: LaurenPyne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index bf7e3e864f0b..78311eb8d832 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -22,7 +22,7 @@ let
     comment = "All-in-one 3D slicer for Resin and Filament";
     desktopName = "LycheeSlicer";
     noDisplay = false;
-    exec = "lycheeslicer";
+    exec = "lycheeslicer %U";
     terminal = false;
     mimeTypes = [ "model/stl" ];
     categories = [ "Graphics" ];
