From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bililiverecorder: 2.18.0 -> 2.20.0
Date: Sat, 12 Sep 2026 15:05:05 +0000
Message-ID: <562619.patch.6a98bd7f4cff@nixpkgs.nixlore.dev>
In-Reply-To: <562619@nixpkgs.nixlore.dev>
References: <562619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562619/commits/6a98bd7f4cff73e4438666d9606f2bf406a119f4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bi/bililiverecorder/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bi/bililiverecorder/package.nix b/pkgs/by-name/bi/bililiverecorder/package.nix
index 2267033f964c..9d6b588b5448 100644
--- a/pkgs/by-name/bi/bililiverecorder/package.nix
+++ b/pkgs/by-name/bi/bililiverecorder/package.nix
@@ -16,11 +16,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "bililiverecorder";
-  version = "2.18.0";
+  version = "2.20.0";
 
   src = fetchzip {
     url = "https://github.com/BililiveRecorder/BililiveRecorder/releases/download/v${finalAttrs.version}/BililiveRecorder-CLI-any.zip";
-    hash = "sha256-b1hHLf0w+XwBBbnvP07Ik6bwIWSs13MPVjIN5b1n+C4=";
+    hash = "sha256-nlXjPUvsi/mn3nHfTCXh1Irjjs5qFezjPS8iELCcSUc=";
     stripRoot = false;
   };
 
