From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] backrest: add maintainer phanirithvij
Date: Tue, 17 Feb 2026 00:59:46 +0000
Message-ID: <491229.patch.e8f0b963da95@nixpkgs.nixlore.dev>
In-Reply-To: <491229@nixpkgs.nixlore.dev>
References: <491229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491229/commits/e8f0b963da956fcb23520b0530a041fe10d7a43e
X-GitHub-Login: alexandru0-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/backrest/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ba/backrest/package.nix b/pkgs/by-name/ba/backrest/package.nix
index a0b2e6758e24..0e79b0605e0d 100644
--- a/pkgs/by-name/ba/backrest/package.nix
+++ b/pkgs/by-name/ba/backrest/package.nix
@@ -191,6 +191,7 @@ buildGoModule (finalAttrs: {
     maintainers = with lib.maintainers; [
       iedame
       alexandru0-dev
+      phanirithvij
     ];
     mainProgram = "backrest";
     platforms = lib.platforms.unix;
