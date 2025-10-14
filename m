From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kdePackages.kio-fuse: 5.1.0 -> 5.1.1
Date: Tue, 14 Oct 2025 00:33:51 +0000
Message-ID: <451822.patch.997953b16a8f@nixpkgs.nixlore.dev>
In-Reply-To: <451822@nixpkgs.nixlore.dev>
References: <451822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451822/commits/997953b16a8fb9d3ec16b3891d55c44fc1291c02
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/kde/misc/kio-fuse/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/kde/misc/kio-fuse/default.nix b/pkgs/kde/misc/kio-fuse/default.nix
index cf28083b0813..ec1fb884f853 100644
--- a/pkgs/kde/misc/kio-fuse/default.nix
+++ b/pkgs/kde/misc/kio-fuse/default.nix
@@ -7,11 +7,11 @@
 }:
 mkKdeDerivation rec {
   pname = "kio-fuse";
-  version = "5.1.0";
+  version = "5.1.1";
 
   src = fetchurl {
     url = "mirror://kde/stable/kio-fuse/kio-fuse-${version}.tar.xz";
-    hash = "sha256-fRBFgSJ9Whm0JLM/QWjRgVVrEBXW3yIY4BqI1kRJ6Us=";
+    hash = "sha256-rfaqfOBVwJh+cWqTrAHzwKl8EoBCFEPNayHg5x12PRQ=";
   };
 
   extraNativeBuildInputs = [ pkg-config ];
