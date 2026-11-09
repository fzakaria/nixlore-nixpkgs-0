From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages.rtl88x2bu: unstable-2026-08-18 -> unstable-2026-10-27
Date: Mon, 09 Nov 2026 09:06:42 +0000
Message-ID: <585321.patch.e59b6ad597b0@nixpkgs.nixlore.dev>
In-Reply-To: <585321@nixpkgs.nixlore.dev>
References: <585321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585321/commits/e59b6ad597b0f613690375291051d87c0519faf6
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Includes backport of `drvwrap` removal to older kernels.

This fixes broken builds on Hydra.
---
 pkgs/os-specific/linux/rtl88x2bu/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl88x2bu/default.nix b/pkgs/os-specific/linux/rtl88x2bu/default.nix
index 93795741f147..3bd604915ff4 100644
--- a/pkgs/os-specific/linux/rtl88x2bu/default.nix
+++ b/pkgs/os-specific/linux/rtl88x2bu/default.nix
@@ -10,14 +10,14 @@
 
 stdenv.mkDerivation {
   pname = "rtl88x2bu";
-  version = "${kernel.version}-unstable-2026-08-18";
+  version = "${kernel.version}-unstable-2026-10-27";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "RinCat";
     repo = "RTL88x2BU-Linux-Driver";
-    rev = "ad889cc324baf2f13724e3d7b6e880804d3adae7";
-    hash = "sha256-COMFTSlaDeWdRLMmpJOK7hyCXeUC9QX2D5YIortl/ko=";
+    rev = "465ae7cb522a382adc85ea5c31f228af8d172148";
+    hash = "sha256-+UDY9B6ZjwkDNbVoYhpwAiZ+cLd72/LMp/mQ6LJN5+0=";
   };
 
   hardeningDisable = [ "pic" ];
