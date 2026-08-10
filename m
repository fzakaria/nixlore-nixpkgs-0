From: "Yureka" <yuka@yuka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] alsa-ucm-conf-asahi: 9 -> 10
Date: Mon, 10 Aug 2026 15:46:34 +0000
Message-ID: <551181.patch.461665976232@nixpkgs.nixlore.dev>
In-Reply-To: <551181@nixpkgs.nixlore.dev>
References: <551181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/551181/commits/4616659762324fd5ad1a827850b52d011283e3d5
X-GitHub-Login: yuyuyureka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AsahiLinux/alsa-ucm-conf-asahi/compare/v9...v10

Changelog: https://github.com/AsahiLinux/alsa-ucm-conf-asahi/releases/tag/v10
---
 pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
index f52781a1dbe2..189f06ad6e34 100644
--- a/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
+++ b/pkgs/by-name/al/alsa-ucm-conf-asahi/package.nix
@@ -9,13 +9,13 @@
 let
   alsa-ucm-conf-asahi = stdenvNoCC.mkDerivation (finalAttrs: {
     pname = "alsa-ucm-conf-asahi";
-    version = "9";
+    version = "10";
 
     src = fetchFromGitHub {
       owner = "AsahiLinux";
       repo = "alsa-ucm-conf-asahi";
       tag = "v${finalAttrs.version}";
-      hash = "sha256-F+NiEP4EKLUVV2oHSVY+fkXlzXcLyywNOolUy9DO8sI=";
+      hash = "sha256-2A5HiaXRplAOi4M6qrihH8GyTT8+ANWs9DyCZhgE8pc=";
     };
 
     installPhase = ''
