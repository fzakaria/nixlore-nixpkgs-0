From: "Mika Tammi" <mikatammi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lln-libparse: enable darwin support
Date: Sun, 01 Nov 2026 02:47:57 +0000
Message-ID: <581626.patch.22f673d48ad9@nixpkgs.nixlore.dev>
In-Reply-To: <581626@nixpkgs.nixlore.dev>
References: <581626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581626/commits/22f673d48ad938a4350a11aa4ebe194710989691
X-GitHub-Login: mikatammi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Mika Tammi <mikatammi@gmail.com>
---
 pkgs/development/python-modules/lln-libparse/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/lln-libparse/package.nix b/pkgs/development/python-modules/lln-libparse/package.nix
index 0f0518aa804f..8574c56adfa0 100644
--- a/pkgs/development/python-modules/lln-libparse/package.nix
+++ b/pkgs/development/python-modules/lln-libparse/package.nix
@@ -46,6 +46,6 @@ buildPythonPackage (finalAttrs: {
     homepage = "https://github.com/librelane/libparse-python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ gonsolo ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.unix;
   };
 })
