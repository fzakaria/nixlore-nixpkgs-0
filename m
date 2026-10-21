From: "staticdev" <staticdev-support@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] seerr: add staticdev as maintainer
Date: Wed, 21 Oct 2026 16:27:22 +0000
Message-ID: <576912.patch.ed105bd68a39@nixpkgs.nixlore.dev>
In-Reply-To: <576912@nixpkgs.nixlore.dev>
References: <576912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576912/commits/ed105bd68a39d517067f60923e52a6fbf6dae2a8
X-GitHub-Login: staticdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/se/seerr/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/se/seerr/package.nix b/pkgs/by-name/se/seerr/package.nix
index 089867c698c0..b9fa3bca68c5 100644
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
