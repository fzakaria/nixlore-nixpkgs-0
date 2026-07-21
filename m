From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpvScripts.uosc-danmaku: 2.0.0 -> 2.1.0
Date: Tue, 21 Jul 2026 18:30:51 +0000
Message-ID: <544305.patch.4c345f2aeea6@nixpkgs.nixlore.dev>
In-Reply-To: <544305@nixpkgs.nixlore.dev>
References: <544305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544305/commits/4c345f2aeea660b39c056e60ba79b08c918eefe5
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix b/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
index ea673c52b76f..a177f5e9b68e 100644
--- a/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
+++ b/pkgs/by-name/mp/mpv/scripts/uosc-danmaku.nix
@@ -6,15 +6,18 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "uosc-danmaku";
-  version = "2.0.0";
+  version = "2.1.0";
 
   src = fetchFromGitHub {
     owner = "Tony15246";
     repo = "uosc_danmaku";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-r4HcrDh4iW8ErfClfX1gkEWp7lVKbLE88fpj3tjYBAI=";
+    hash = "sha256-07J+kNj8wkoLn0bWbER1/xoiT1+60sAziKGivy1/X04=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   dontConfigure = true;
   dontBuild = true;
 
