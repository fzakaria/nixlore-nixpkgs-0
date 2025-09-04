From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] astal.source: 0-unstable-2025-08-11 -> 0-unstable-2025-08-29
Date: Thu, 04 Sep 2025 07:59:23 +0000
Message-ID: <440081.patch.2b12b0c3433e@nixpkgs.nixlore.dev>
In-Reply-To: <440081@nixpkgs.nixlore.dev>
References: <440081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440081/commits/2b12b0c3433eac187786a9c91ad59def10266ef3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/astal/source.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/astal/source.nix b/pkgs/development/libraries/astal/source.nix
index 352af30abc0d..d082d6646c8f 100644
--- a/pkgs/development/libraries/astal/source.nix
+++ b/pkgs/development/libraries/astal/source.nix
@@ -7,15 +7,15 @@ let
   originalDrv = fetchFromGitHub {
     owner = "Aylur";
     repo = "astal";
-    rev = "5d4eef66392b0dff99a63a4f39ff886624bd69dd";
-    hash = "sha256-kzU/3A4k+d3PsgMLohzSh4KJybTqvzqibUVqV2yXCGY=";
+    rev = "20bd8318e4136fbd3d4eb2d64dbabc3acbc915dd";
+    hash = "sha256-iiBU6itpEqE0spXeNJ3uJTfioSyKYjt5bNepykpDXTE=";
   };
 in
 originalDrv.overrideAttrs (
   final: prev: {
     name = "${final.pname}-${final.version}"; # fetchFromGitHub already defines name
     pname = "astal-source";
-    version = "0-unstable-2025-08-11";
+    version = "0-unstable-2025-08-29";
 
     meta = prev.meta // {
       description = "Building blocks for creating custom desktop shells (source)";
