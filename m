From: "ryoppippi" <1560508+ryoppippi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] roots: reorder arguments by usage order
Date: Sat, 24 Jan 2026 19:01:50 +0000
Message-ID: <483433.patch.08db3b3aaf14@nixpkgs.nixlore.dev>
In-Reply-To: <483433@nixpkgs.nixlore.dev>
References: <483433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483433/commits/08db3b3aaf14dff119f9b63d884864dbac3a8a5b
X-GitHub-Login: ryoppippi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/roots/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ro/roots/package.nix b/pkgs/by-name/ro/roots/package.nix
index 524e29f09840..4bb37ad2c0dd 100644
--- a/pkgs/by-name/ro/roots/package.nix
+++ b/pkgs/by-name/ro/roots/package.nix
@@ -2,8 +2,8 @@
   lib,
   fetchFromGitHub,
   buildGoModule,
-  nix-update-script,
   versionCheckHook,
+  nix-update-script,
 }:
 
 buildGoModule (finalAttrs: {
