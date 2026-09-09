From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kmeet: 2.0.1 -> 2.0.2
Date: Wed, 09 Sep 2026 00:38:40 +0000
Message-ID: <561465.patch.4e10a9490672@nixpkgs.nixlore.dev>
In-Reply-To: <561465@nixpkgs.nixlore.dev>
References: <561465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561465/commits/4e10a9490672bc685fbe078ec0a93849f2bfce5e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/km/kmeet/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/km/kmeet/package.nix b/pkgs/by-name/km/kmeet/package.nix
index f3c1575ba5a1..47168dd5cc21 100644
--- a/pkgs/by-name/km/kmeet/package.nix
+++ b/pkgs/by-name/km/kmeet/package.nix
@@ -6,12 +6,12 @@
 
 appimageTools.wrapType2 rec {
   pname = "kmeet";
-  version = "2.0.1";
+  version = "2.0.2";
 
   src = fetchurl {
     url = "https://download.storage5.infomaniak.com/meet/kmeet-desktop-${version}-linux-x86_64.AppImage";
     name = "kmeet-${version}.AppImage";
-    hash = "sha256-0lygBbIwaEydvFEfvADiL2k5GWzVpM1jX4orweriBYw=";
+    hash = "sha256-lHbdfaLqn1QG2cfZCu9i0B1PZ3dDWZNi82PstxX29MI=";
   };
 
   extraInstallCommands =
