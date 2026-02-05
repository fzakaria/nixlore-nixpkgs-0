From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] vikunja-desktop: remove meta = with lib;
Date: Thu, 05 Feb 2026 20:42:20 +0000
Message-ID: <487414.patch.197cd394b863@nixpkgs.nixlore.dev>
In-Reply-To: <487414@nixpkgs.nixlore.dev>
References: <487414@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487414/commits/197cd394b863ec78ebcc444c3a00a3b3f30011d7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/vi/vikunja-desktop/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vi/vikunja-desktop/package.nix b/pkgs/by-name/vi/vikunja-desktop/package.nix
index 0e478625d529..d99641f30eec 100644
--- a/pkgs/by-name/vi/vikunja-desktop/package.nix
+++ b/pkgs/by-name/vi/vikunja-desktop/package.nix
@@ -112,10 +112,10 @@ stdenv.mkDerivation (finalAttrs: {
     ];
   };
 
-  meta = with lib; {
+  meta = {
     description = "Desktop App of the Vikunja to-do list app";
     homepage = "https://vikunja.io/";
-    license = licenses.gpl3Plus;
+    license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ kolaente ];
     mainProgram = "vikunja-desktop";
     inherit (electron.meta) platforms;
