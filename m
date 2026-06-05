From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fprintd: replace systemd dependency with systemdLibs
Date: Fri, 05 Jun 2026 20:47:06 +0000
Message-ID: <528571.patch.57bc3b02d71e@nixpkgs.nixlore.dev>
In-Reply-To: <528571@nixpkgs.nixlore.dev>
References: <528571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528571/commits/57bc3b02d71e08e756311f10272f4e17b140741f
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fp/fprintd/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fp/fprintd/package.nix b/pkgs/by-name/fp/fprintd/package.nix
index 5e8595860e2c..9ec44c877d76 100644
--- a/pkgs/by-name/fp/fprintd/package.nix
+++ b/pkgs/by-name/fp/fprintd/package.nix
@@ -18,7 +18,7 @@
   polkit,
   nss,
   pam,
-  systemd,
+  systemdLibs,
   libfprint,
   python3,
 }:
@@ -58,7 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
     polkit
     nss
     pam
-    systemd
+    systemdLibs
     libfprint
   ];
 
