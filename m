From: "Conor" <conorboyle07@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lollypop: add choco98 to maintainers
Date: Sun, 08 Nov 2026 01:46:43 +0000
Message-ID: <584787.patch.d5ca3fab7437@nixpkgs.nixlore.dev>
In-Reply-To: <584787@nixpkgs.nixlore.dev>
References: <584787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584787/commits/d5ca3fab7437ceae73aa601b4d38073df471e60e
X-GitHub-Login: chocoblocko9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/lollypop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/lo/lollypop/package.nix b/pkgs/by-name/lo/lollypop/package.nix
index f70c72de3218..789cc2de40da 100644
--- a/pkgs/by-name/lo/lollypop/package.nix
+++ b/pkgs/by-name/lo/lollypop/package.nix
@@ -113,7 +113,10 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     description = "Modern music player for GNOME";
     homepage = "https://gitlab.gnome.org/World/lollypop";
     license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ lovesegfault ];
+    maintainers = with lib.maintainers; [
+      choco98
+      lovesegfault
+    ];
     platforms = lib.platforms.linux;
     mainProgram = "lollypop";
   };
