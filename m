From: "Jeremy Baxter" <jeremy@baxters.nz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] fcgi: orphan
Date: Tue, 18 Aug 2026 22:25:15 +0000
Message-ID: <554092.patch.21f5732535cc@nixpkgs.nixlore.dev>
In-Reply-To: <554092@nixpkgs.nixlore.dev>
References: <554092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554092/commits/21f5732535cc4ace15843e2f141fadc3dce783e3
X-GitHub-Login: jtbx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fcgi/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fcgi/package.nix b/pkgs/by-name/fc/fcgi/package.nix
index f6ceef9cea7f..5a4563f84607 100644
--- a/pkgs/by-name/fc/fcgi/package.nix
+++ b/pkgs/by-name/fc/fcgi/package.nix
@@ -26,6 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.oml;
     mainProgram = "cgi-fcgi";
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ jtbx ];
+    maintainers = [ ];
   };
 })
