From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sof-firmware: change sourceProvenance to binaryFirmware
Date: Wed, 19 Nov 2025 13:34:20 +0000
Message-ID: <463188.patch.ee2702bc655e@nixpkgs.nixlore.dev>
In-Reply-To: <463188@nixpkgs.nixlore.dev>
References: <463188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463188/commits/ee2702bc655e6d6acc193067123cc705410db21d
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/sof-firmware/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sof-firmware/package.nix b/pkgs/by-name/so/sof-firmware/package.nix
index a9e5405b42ad..9db60c606e91 100644
--- a/pkgs/by-name/so/sof-firmware/package.nix
+++ b/pkgs/by-name/so/sof-firmware/package.nix
@@ -42,6 +42,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       hmenke
     ];
     platforms = with lib.platforms; linux;
-    sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
   };
 })
