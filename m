From: "Maxim Moskalets" <Maxim.Moskalets@kaspersky.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] picoscope: fix gsettings schemas (#464318)
Date: Sun, 23 Nov 2025 16:47:12 +0000
Message-ID: <464321.patch.62be5c12576e@nixpkgs.nixlore.dev>
In-Reply-To: <464321@nixpkgs.nixlore.dev>
References: <464321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464321/commits/62be5c12576e5891f7e037e2b3273785166331ac
X-GitHub-Login: maxmosk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/picoscope/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/pi/picoscope/package.nix b/pkgs/by-name/pi/picoscope/package.nix
index d1c04fda0f14..913c9d56b103 100644
--- a/pkgs/by-name/pi/picoscope/package.nix
+++ b/pkgs/by-name/pi/picoscope/package.nix
@@ -18,6 +18,7 @@
   systemdMinimal,
   onetbb,
   writeTextDir,
+  wrapGAppsHook4,
 }:
 
 let
@@ -57,6 +58,7 @@ stdenv.mkDerivation {
   nativeBuildInputs = [
     dpkg
     makeWrapper
+    wrapGAppsHook4
   ];
 
   buildInputs = libraries;
