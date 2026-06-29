From: "teutat3s" <10206665+teutat3s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] metal-cli: remove myself from maintainers
Date: Mon, 29 Jun 2026 21:15:19 +0000
Message-ID: <536810.patch.e9ba6ae7f22c@nixpkgs.nixlore.dev>
In-Reply-To: <536810@nixpkgs.nixlore.dev>
References: <536810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536810/commits/e9ba6ae7f22ce6bacb224deaa6bf33dae0e1c148
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2eba2d2bf077a676a8efc71502044e5b5bed084c)
---
 pkgs/by-name/me/metal-cli/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/metal-cli/package.nix b/pkgs/by-name/me/metal-cli/package.nix
index 81d1daf470b3..159e413645af 100644
--- a/pkgs/by-name/me/metal-cli/package.nix
+++ b/pkgs/by-name/me/metal-cli/package.nix
@@ -48,9 +48,7 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/equinix/metal-cli/";
     changelog = "https://github.com/equinix/metal-cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      teutat3s
-    ];
+    maintainers = [ ];
     mainProgram = "metal";
   };
 })
