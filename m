From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] hid-tools: fix license
Date: Fri, 12 Jun 2026 18:21:01 +0000
Message-ID: <531100.patch.d37e005252cf@nixpkgs.nixlore.dev>
In-Reply-To: <531100@nixpkgs.nixlore.dev>
References: <531100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531100/commits/d37e005252cf02a99212bda88d2e8e29b3a8c6c1
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hid-tools/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hi/hid-tools/package.nix b/pkgs/by-name/hi/hid-tools/package.nix
index b85d590e2b01..0a3496b5023e 100644
--- a/pkgs/by-name/hi/hid-tools/package.nix
+++ b/pkgs/by-name/hi/hid-tools/package.nix
@@ -49,7 +49,7 @@ python3Packages.buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python scripts to manipulate HID data";
     homepage = "https://gitlab.freedesktop.org/libevdev/hid-tools";
-    license = lib.licenses.mit;
+    license = lib.licenses.gpl2Plus;
     teams = [ lib.teams.freedesktop ];
   };
 })
