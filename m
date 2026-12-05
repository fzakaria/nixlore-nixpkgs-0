From: "Anne Jan Brouwer" <brouwer@annejan.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qtpass: 1.8.3 -> 1.8.5
Date: Sat, 05 Dec 2026 11:22:11 +0000
Message-ID: <597895.patch.097d3644518b@nixpkgs.nixlore.dev>
In-Reply-To: <597895@nixpkgs.nixlore.dev>
References: <597895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597895/commits/097d3644518be6b3450206ad8806602588178408
X-GitHub-Login: annejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/IJHack/QtPass/blob/v1.8.5/CHANGELOG.md
Assisted-by: Claude Code:claude-fable-5-2
---
 pkgs/by-name/qt/qtpass/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/qt/qtpass/package.nix b/pkgs/by-name/qt/qtpass/package.nix
index a782ba848915..8e21e7af2057 100644
--- a/pkgs/by-name/qt/qtpass/package.nix
+++ b/pkgs/by-name/qt/qtpass/package.nix
@@ -13,13 +13,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "qtpass";
-  version = "1.8.3";
+  version = "1.8.5";
 
   src = fetchFromGitHub {
     owner = "IJHack";
     repo = "QtPass";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6PIQwMtz5Zv+BOmM4BsZwz1btgMsB2+hJieVGERjS6M=";
+    hash = "sha256-2hNrI0oVCEGBZxjK+ablVn8aIbSyxHz3jSBFA/dNI5w=";
   };
 
   postPatch = ''
