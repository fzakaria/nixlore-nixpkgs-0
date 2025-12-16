From: "Petr Portnov" <mrjarviscraft+nix@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fclones-gui: add progrm_jarvis to maintainers
Date: Tue, 16 Dec 2025 13:00:32 +0000
Message-ID: <471338.patch.b4045498956f@nixpkgs.nixlore.dev>
In-Reply-To: <471338@nixpkgs.nixlore.dev>
References: <471338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471338/commits/b4045498956fbeb6bca956df875edeb5a38b34d7
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fc/fclones-gui/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/fc/fclones-gui/package.nix b/pkgs/by-name/fc/fclones-gui/package.nix
index b1fe713d7aa0..6d8e0cee5182 100644
--- a/pkgs/by-name/fc/fclones-gui/package.nix
+++ b/pkgs/by-name/fc/fclones-gui/package.nix
@@ -46,6 +46,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/pkolaczk/fclones-gui";
     changelog = "https://github.com/pkolaczk/fclones-gui/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.progrm_jarvis ];
   };
 })
