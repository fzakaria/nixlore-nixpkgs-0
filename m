From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mouse_m908: 3.4 -> 3.5
Date: Mon, 17 Nov 2025 19:41:29 +0000
Message-ID: <462674.patch.bd83fd1eb6c1@nixpkgs.nixlore.dev>
In-Reply-To: <462674@nixpkgs.nixlore.dev>
References: <462674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462674/commits/bd83fd1eb6c16693ad8091322df58b6433c6bb5d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mo/mouse_m908/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mo/mouse_m908/package.nix b/pkgs/by-name/mo/mouse_m908/package.nix
index 8b0797f54114..8b8a9e163590 100644
--- a/pkgs/by-name/mo/mouse_m908/package.nix
+++ b/pkgs/by-name/mo/mouse_m908/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "mouse_m908";
-  version = "3.4";
+  version = "3.5";
 
   src = fetchFromGitHub {
     owner = "dokutan";
     repo = "mouse_m908";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-sCAvjNpJYkp4G0KkDJtHOBR1vc80DZJtWR2W9gakkzQ=";
+    hash = "sha256-wuYttLCLw0XJ56Xur1aVPpNq9AcsLp2/NADRsVXTugM=";
   };
 
   nativeBuildInputs = [
