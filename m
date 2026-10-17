From: "Rafael Irgolic" <hello@irgolic.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-desktop: add irgolic as maintainer
Date: Sat, 17 Oct 2026 13:03:22 +0000
Message-ID: <575247.patch.80bdc6ed17a2@nixpkgs.nixlore.dev>
In-Reply-To: <575247@nixpkgs.nixlore.dev>
References: <575247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575247/commits/80bdc6ed17a24c171b92e335642aceb1550dde13
X-GitHub-Login: irgolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/je/jellyfin-desktop/package.nix b/pkgs/by-name/je/jellyfin-desktop/package.nix
index 4dec684f4dca..98feef60ab66 100644
--- a/pkgs/by-name/je/jellyfin-desktop/package.nix
+++ b/pkgs/by-name/je/jellyfin-desktop/package.nix
@@ -88,6 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       jojosch
       paumr
+      irgolic
     ];
     mainProgram = "jellyfin-desktop";
   };
