From: =?utf-8?q?Johannes_R=C3=B6hl?= <joroehl@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] vkd3d-proton: 3.0.1 -> 3.2
Date: Tue, 14 Jul 2026 13:21:21 +0000
Message-ID: <541792.patch.4a54d995009c@nixpkgs.nixlore.dev>
In-Reply-To: <541792@nixpkgs.nixlore.dev>
References: <541792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541792/commits/4a54d995009cd6fa9377f5947418dd7ee14a2117
X-GitHub-Login: Borgvall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vk/vkd3d-proton/sources.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vk/vkd3d-proton/sources.nix b/pkgs/by-name/vk/vkd3d-proton/sources.nix
index e611e16b5fd0..3fe7a7ca8b35 100644
--- a/pkgs/by-name/vk/vkd3d-proton/sources.nix
+++ b/pkgs/by-name/vk/vkd3d-proton/sources.nix
@@ -5,7 +5,7 @@
     let
       self = {
         pname = "vkd3d-proton";
-        version = "3.0.1";
+        version = "3.2";
 
         src = fetchFromGitHub {
           owner = "HansKristian-Work";
@@ -31,7 +31,7 @@
             git describe --always --tags --dirty=+ > .nixpkgs-auxfiles/vkd3d_version
             find $out -name .git -print0 | xargs -0 rm -fr
           '';
-          hash = "sha256-PFJU5x/Zd5+AytNag69aqessmZTSvDdTZ62z74w5xlU=";
+          hash = "sha256-4hhNPs5ZPSPO/Ctinunzz4SsNMVTEFW8jPLWrnHHMxA=";
         };
       };
     in
