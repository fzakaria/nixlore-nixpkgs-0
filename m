From: "Anthony ROUSSEL" <anthony@roussel.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unrar-free: add anthonyroussel to maintainers
Date: Tue, 27 Jan 2026 22:49:10 +0000
Message-ID: <484564.patch.de9779620480@nixpkgs.nixlore.dev>
In-Reply-To: <484564@nixpkgs.nixlore.dev>
References: <484564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484564/commits/de97796204809e29fe4dc674f1b7f113defe3765
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unrar-free/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unrar-free/package.nix b/pkgs/by-name/un/unrar-free/package.nix
index 01d11d8747ee..3f445bfd2e02 100644
--- a/pkgs/by-name/un/unrar-free/package.nix
+++ b/pkgs/by-name/un/unrar-free/package.nix
@@ -45,7 +45,10 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/bgermann/unrar-free";
     license = lib.licenses.gpl2Plus;
     mainProgram = "unrar-free";
-    maintainers = with lib.maintainers; [ thiagokokada ];
+    maintainers = with lib.maintainers; [
+      anthonyroussel
+      thiagokokada
+    ];
     platforms = lib.platforms.unix;
     broken = stdenv.hostPlatform.isDarwin;
   };
