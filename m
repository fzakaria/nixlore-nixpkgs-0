From: "Jost Alemann" <alemann@posteo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lazydocker: 0.24.3 -> 0.24.4
Date: Sat, 17 Jan 2026 08:29:45 +0000
Message-ID: <480946.patch.1ef5bc4c3602@nixpkgs.nixlore.dev>
In-Reply-To: <480946@nixpkgs.nixlore.dev>
References: <480946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480946/commits/1ef5bc4c36021cd376d3e9534c8c419cbded06a1
X-GitHub-Login: ddogfoodd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/jesseduffield/lazydocker/releases/tag/v0.24.4
Diff:
https://github.com/jesseduffield/lazydocker/compare/v0.24.3...v0.24.4
---
 pkgs/by-name/la/lazydocker/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/la/lazydocker/package.nix b/pkgs/by-name/la/lazydocker/package.nix
index fe57e737db12..967fe27821db 100644
--- a/pkgs/by-name/la/lazydocker/package.nix
+++ b/pkgs/by-name/la/lazydocker/package.nix
@@ -8,13 +8,13 @@
 
 buildGoModule rec {
   pname = "lazydocker";
-  version = "0.24.3";
+  version = "0.24.4";
 
   src = fetchFromGitHub {
     owner = "jesseduffield";
     repo = "lazydocker";
     rev = "v${version}";
-    sha256 = "sha256-JbiG3cy+nn9BWJxX43YW+FKmWvsJPtRZ9NdMHtulzcw=";
+    sha256 = "sha256-cW90/yblSLBkcR4ZdtcSI9MXFjOUxyEectjRn9vZwvg=";
   };
 
   vendorHash = null;
