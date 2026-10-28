From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] brasero: Add maintainer JuliusFreudenberger
Date: Wed, 28 Oct 2026 23:47:09 +0000
Message-ID: <580300.patch.4c8b23b9e694@nixpkgs.nixlore.dev>
In-Reply-To: <580300@nixpkgs.nixlore.dev>
References: <580300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580300/commits/4c8b23b9e6944d0ab5ef81fc6f7823bbe382d581
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/br/brasero-unwrapped/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/br/brasero-unwrapped/package.nix b/pkgs/by-name/br/brasero-unwrapped/package.nix
index 269bcc91f811..188658e1f2e9 100644
--- a/pkgs/by-name/br/brasero-unwrapped/package.nix
+++ b/pkgs/by-name/br/brasero-unwrapped/package.nix
@@ -83,7 +83,10 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "Gnome CD/DVD Burner";
     homepage = "https://gitlab.gnome.org/GNOME/brasero";
-    maintainers = [ lib.maintainers.bdimcheff ];
+    maintainers = [
+      lib.maintainers.bdimcheff
+      lib.maintainers.juliusfreudenberger
+    ];
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.linux;
     mainProgram = "brasero";
