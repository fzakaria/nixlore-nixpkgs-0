From: "tar" <git@mothzarella.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vesktop: add mothzarella as maintainer
Date: Sun, 19 Jul 2026 19:34:10 +0000
Message-ID: <543601.patch.4324a172654c@nixpkgs.nixlore.dev>
In-Reply-To: <543601@nixpkgs.nixlore.dev>
References: <543601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543601/commits/4324a172654c0d0a1e0877dd5e9cc785d76b7bdc
X-GitHub-Login: mothzarella
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ve/vesktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ve/vesktop/package.nix b/pkgs/by-name/ve/vesktop/package.nix
index 13c5d5da879d..b289e021dfea 100644
--- a/pkgs/by-name/ve/vesktop/package.nix
+++ b/pkgs/by-name/ve/vesktop/package.nix
@@ -191,6 +191,7 @@ stdenv.mkDerivation (finalAttrs: {
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [
       getchoo
+      mothzarella
       Scrumplex
       vgskye
       pluiedev
