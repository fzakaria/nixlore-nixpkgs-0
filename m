From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dopamine: 3.0.4 -> 3.0.6
Date: Thu, 04 Jun 2026 04:43:04 +0000
Message-ID: <527844.patch.057cdecff344@nixpkgs.nixlore.dev>
In-Reply-To: <527844@nixpkgs.nixlore.dev>
References: <527844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527844/commits/057cdecff344721a328ae585e18ae984108a7f38
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dopamine/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/do/dopamine/package.nix b/pkgs/by-name/do/dopamine/package.nix
index 6702fad34cba..f303b7c7343f 100644
--- a/pkgs/by-name/do/dopamine/package.nix
+++ b/pkgs/by-name/do/dopamine/package.nix
@@ -7,11 +7,11 @@
 }:
 appimageTools.wrapType2 rec {
   pname = "dopamine";
-  version = "3.0.4";
+  version = "3.0.6";
 
   src = fetchurl {
     url = "https://github.com/digimezzo/dopamine/releases/download/v${version}/Dopamine-${version}.AppImage";
-    hash = "sha256-sm8/ZzSqa1CsQJ7XfQ67yAKX5rR9E8J/Z6v1rLVhNwI=";
+    hash = "sha256-OwiriYT4vWS5lMB+xMsHcS9VfBA9ikXPcPBPqTu/Xrg=";
   };
 
   nativeBuildInputs = [ makeWrapper ];
