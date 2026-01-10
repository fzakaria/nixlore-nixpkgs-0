From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] treewide: rename all references to xorg.xdriinfo to xdriinfo
Date: Sat, 10 Jan 2026 21:51:33 +0000
Message-ID: <478832.patch.f0db741a4cee@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/f0db741a4ceeda6b8f165bfc8ddd21dcc966cf94
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/xq/xquartz/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index a510263641ef..65f28396e6ce 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xdriinfo,
   xdpyinfo,
   xdm,
   xcursorgen,
@@ -153,7 +154,7 @@ let
     xcursorgen
     xdm
     xdpyinfo
-    xorg.xdriinfo
+    xdriinfo
     xorg.xev
     xorg.xeyes
     xorg.xfs
