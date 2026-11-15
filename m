From: "Keith Pine" <keith.pine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] scantpaper: install Appstream metainfo
Date: Sun, 15 Nov 2026 04:45:21 +0000
Message-ID: <588469.patch.387583ad14f3@nixpkgs.nixlore.dev>
In-Reply-To: <588469@nixpkgs.nixlore.dev>
References: <588469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588469/commits/387583ad14f3c2e0db144520692f14d7bdd135c5
X-GitHub-Login: jfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/issues/574149
---
 pkgs/by-name/sc/scantpaper/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/sc/scantpaper/package.nix b/pkgs/by-name/sc/scantpaper/package.nix
index 7a77b50abdae..590785ffbf50 100644
--- a/pkgs/by-name/sc/scantpaper/package.nix
+++ b/pkgs/by-name/sc/scantpaper/package.nix
@@ -133,6 +133,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     install -Dm444 \
       org.scantpaper.desktop \
       $out/share/applications/org.scantpaper.desktop
+
+    install -Dm644 org.scantpaper.desktop.metainfo.xml -t $out/share/metainfo
   '';
 
   meta = {
