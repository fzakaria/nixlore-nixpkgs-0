From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] seerr: add staticdev as maintainer
Date: Wed, 21 Oct 2026 16:32:20 +0000
Message-ID: <576914.patch.239872b9eeaa@nixpkgs.nixlore.dev>
In-Reply-To: <576914@nixpkgs.nixlore.dev>
References: <576914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576914/commits/239872b9eeaae2372fe979e5e01440febfa39765
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seerr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
index f531064e40d5..106b218c94b5 100644
--- a/pkgs/by-name/se/seerr/package.nix
+++ b/pkgs/by-name/se/seerr/package.nix
@@ -95,6 +95,7 @@ stdenv.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [
       camillemndn
       fallenbagel
+      staticdev
     ];
     platforms = lib.platforms.linux;
     mainProgram = "seerr";
