From: "Givi" <gvtsvariani@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fet-sh: add givikuna as maintainer
Date: Tue, 10 Nov 2026 07:21:23 +0000
Message-ID: <585960.patch.1c61b4953cd7@nixpkgs.nixlore.dev>
In-Reply-To: <585960@nixpkgs.nixlore.dev>
References: <585960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585960/commits/1c61b4953cd711dd6cfc936f06e65e8354cb73fa
X-GitHub-Login: givikuna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fe/fet-sh/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fe/fet-sh/package.nix b/pkgs/by-name/fe/fet-sh/package.nix
index 91c7dcd1e1e9..4670d870adb0 100644
--- a/pkgs/by-name/fe/fet-sh/package.nix
+++ b/pkgs/by-name/fe/fet-sh/package.nix
@@ -28,7 +28,10 @@ stdenvNoCC.mkDerivation rec {
     homepage = "https://github.com/eepykate/fet.sh";
     license = lib.licenses.isc;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ elkowar ];
+    maintainers = with lib.maintainers; [
+      elkowar
+      givikuna
+    ];
     mainProgram = "fet.sh";
   };
 }
