From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pop-hp-wallpapers: 0-unstable-2022-04-01 -> 0-unstable-2025-10-28
Date: Sun, 02 Nov 2025 05:36:14 +0000
Message-ID: <457716.patch.df033f9879b8@nixpkgs.nixlore.dev>
In-Reply-To: <457716@nixpkgs.nixlore.dev>
References: <457716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457716/commits/df033f9879b8c2bcbee8ffefc0f93ece37856fb3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/pop-hp-wallpapers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/po/pop-hp-wallpapers/package.nix b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
index 92e10c5e06b1..535476b673cb 100644
--- a/pkgs/by-name/po/pop-hp-wallpapers/package.nix
+++ b/pkgs/by-name/po/pop-hp-wallpapers/package.nix
@@ -8,15 +8,15 @@
 
 stdenvNoCC.mkDerivation {
   pname = "pop-hp-wallpapers";
-  version = "0-unstable-2022-04-01";
+  version = "0-unstable-2025-10-28";
 
   src = fetchFromGitHub {
     owner = "pop-os";
     repo = "hp-wallpapers";
-    rev = "df86078846b0a2a4e3e64f584aaf2a21be47a7eb";
+    rev = "94f7df30f6bf1c3d71522018852d77c10b920ea3";
     forceFetchGit = true;
     fetchLFS = true;
-    hash = "sha256-NGSvPC9GadqqqgGH9uDNAYuSwfagosmCAE6QmDtmdMw=";
+    hash = "sha256-AthVQ9kQO+CvSH1xxz/U6WzAtpcXK1gvRwKyeo0vMSs=";
   };
 
   nativeBuildInputs = [ imagemagick ];
