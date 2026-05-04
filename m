From: "Nadir Ishiguro" <23151917+nadir-ishiguro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] polychromatic: add nadir-ishiguro to maintainers
Date: Mon, 04 May 2026 21:30:18 +0000
Message-ID: <516643.patch.f7a236b3d8d2@nixpkgs.nixlore.dev>
In-Reply-To: <516643@nixpkgs.nixlore.dev>
References: <516643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/516643/commits/f7a236b3d8d25b4ce4ce0135bc541fd469d59bd8
X-GitHub-Login: nadir-ishiguro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/po/polychromatic/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/po/polychromatic/package.nix b/pkgs/by-name/po/polychromatic/package.nix
index 4ab49d3f54c7..5e5f7c11dacf 100644
--- a/pkgs/by-name/po/polychromatic/package.nix
+++ b/pkgs/by-name/po/polychromatic/package.nix
@@ -83,7 +83,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     changelog = "https://github.com/polychromatic/polychromatic/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ evanjs ];
+    maintainers = with lib.maintainers; [
+      evanjs
+      nadir-ishiguro
+    ];
     mainProgram = "polychromatic-controller";
   };
 })
