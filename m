From: "DaRacci" <me@racci.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lycheeslicer: add argument passthrough to desktop item
Date: Wed, 30 Sep 2026 07:27:11 +0000
Message-ID: <568516.patch.7d4d3a3cf64f@nixpkgs.nixlore.dev>
In-Reply-To: <568516@nixpkgs.nixlore.dev>
References: <568516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568516/commits/7d4d3a3cf64f37abad9920d3bd96378b375af243
X-GitHub-Login: DaRacci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ly/lycheeslicer/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ly/lycheeslicer/package.nix b/pkgs/by-name/ly/lycheeslicer/package.nix
index a4dd7bc86188..4e1ffac76ba4 100644
--- a/pkgs/by-name/ly/lycheeslicer/package.nix
+++ b/pkgs/by-name/ly/lycheeslicer/package.nix
@@ -22,7 +22,7 @@ let
     comment = "All-in-one 3D slicer for Resin and Filament";
     desktopName = "LycheeSlicer";
     noDisplay = false;
-    exec = "lycheeslicer";
+    exec = "lycheeslicer %U";
     terminal = false;
     mimeTypes = [
       "model/stl"
