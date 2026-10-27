From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soundsource: 6.1.1 -> 6.2.0
Date: Tue, 27 Oct 2026 20:10:52 +0000
Message-ID: <579773.patch.47b52bf6de56@nixpkgs.nixlore.dev>
In-Reply-To: <579773@nixpkgs.nixlore.dev>
References: <579773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579773/commits/47b52bf6de5606caca64dd1a3bbd935eea9a27a2
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/so/soundsource/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/soundsource/package.nix b/pkgs/by-name/so/soundsource/package.nix
index 639ef0562e2f..df4262c74508 100644
--- a/pkgs/by-name/so/soundsource/package.nix
+++ b/pkgs/by-name/so/soundsource/package.nix
@@ -5,11 +5,11 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "soundsource";
-  version = "6.1.1";
+  version = "6.2.0";
 
   src = fetchzip {
-    url = "https://web.archive.org/web/20260815122132/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
-    hash = "sha256-yzZF/MAkj9hFYVsde5br51Of5y0ZE90ryc881BGTyz8=";
+    url = "https://web.archive.org/web/20261112000126/https://cdn.rogueamoeba.com/soundsource/download/SoundSource.zip";
+    hash = "sha256-eHe1RFGpFS/6woXrxbGd+88j8fXY2hmdR/gjXj8MXrw=";
   };
 
   dontUnpack = true;
