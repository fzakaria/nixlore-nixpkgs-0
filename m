From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/4]_yaziPlugins.projects:_0-unstable-2026-09-19_?= =?utf-8?q?=E2=86=92_0-unstable-2026-11-02?=
Date: Mon, 09 Nov 2026 16:19:06 +0000
Message-ID: <585556.patch.f70d75caf6f5@nixpkgs.nixlore.dev>
In-Reply-To: <585556@nixpkgs.nixlore.dev>
References: <585556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585556/commits/f70d75caf6f5aeabeffa88a42b4ec8213b9e1090
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compare: https://github.com/MasouShizuka/projects.yazi/compare/181ebafba6320244ffd132f0e234b2a523b5ee00...991501f5a5d5fc037a7143c65ec6efdbeee46426
---
 pkgs/by-name/ya/yazi/plugins/projects/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ya/yazi/plugins/projects/default.nix b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
index 8cfbef554deb..923930b9d996 100644
--- a/pkgs/by-name/ya/yazi/plugins/projects/default.nix
+++ b/pkgs/by-name/ya/yazi/plugins/projects/default.nix
@@ -5,13 +5,13 @@
 }:
 mkYaziPlugin {
   pname = "projects.yazi";
-  version = "0-unstable-2026-09-19";
+  version = "0-unstable-2026-11-02";
 
   src = fetchFromGitHub {
     owner = "MasouShizuka";
     repo = "projects.yazi";
-    rev = "181ebafba6320244ffd132f0e234b2a523b5ee00";
-    hash = "sha256-pe1ygeaKtSRUkWhxpq3VMoVFUmqBbEGbO2dTbio6bcw=";
+    rev = "991501f5a5d5fc037a7143c65ec6efdbeee46426";
+    hash = "sha256-N8pb/hdWU5XSChadBbZGkcKkUq/9iY+FfrBZ7ffn+E4=";
   };
 
   meta = {
