From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pear-desktop: add LodWKobku as a maintainer
Date: Tue, 28 Apr 2026 16:15:49 +0000
Message-ID: <514459.patch.12640951f682@nixpkgs.nixlore.dev>
In-Reply-To: <514459@nixpkgs.nixlore.dev>
References: <514459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514459/commits/12640951f6820728909157a09b3c68be0866ed66
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pe/pear-desktop/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pe/pear-desktop/package.nix b/pkgs/by-name/pe/pear-desktop/package.nix
index e0409c5a5e75..c1b51043cc0d 100644
--- a/pkgs/by-name/pe/pear-desktop/package.nix
+++ b/pkgs/by-name/pe/pear-desktop/package.nix
@@ -130,6 +130,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       aacebedo
       SuperSandro2000
+      LodWKobku
     ];
     mainProgram = "pear-desktop";
     platforms = [
