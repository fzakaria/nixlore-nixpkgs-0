From: "Firelight Flagboy" <firelight.flagboy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] joystickwake: Update meta.homepage URL to Codeberg
Date: Fri, 07 Aug 2026 15:38:59 +0000
Message-ID: <550222.patch.410d2bc1fba0@nixpkgs.nixlore.dev>
In-Reply-To: <550222@nixpkgs.nixlore.dev>
References: <550222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550222/commits/410d2bc1fba08371699be6dc7669c5a41d062647
X-GitHub-Login: FirelightFlagboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the previous commit (00aaffcbf620148233c62c02454024091de20699) that update the source to point to Codeberg,
I forget to update the homepage URL.
---
 pkgs/by-name/jo/joystickwake/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/jo/joystickwake/package.nix b/pkgs/by-name/jo/joystickwake/package.nix
index e8001e3273f4..603d4da8f7e9 100644
--- a/pkgs/by-name/jo/joystickwake/package.nix
+++ b/pkgs/by-name/jo/joystickwake/package.nix
@@ -37,7 +37,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
       Linux gamers often find themselves unexpectedly staring at a blank screen, because their display server fails to recognize game controllers as input devices, allowing the screen blanker to activate during gameplay.
       This program works around the problem by temporarily disabling screen blankers when joystick activity is detected.
     '';
-    homepage = "https://github.com/foresto/joystickwake";
+    homepage = "https://codeberg.org/forestix/joystickwake";
     maintainers = with lib.maintainers; [ bertof ];
     license = lib.licenses.mit;
     platforms = lib.platforms.linux;
