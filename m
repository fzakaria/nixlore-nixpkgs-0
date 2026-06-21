From: "Alexandru Nechita" <alexandru.italia32@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] backrest: add maintainer phanirithvij
Date: Sun, 21 Jun 2026 15:01:58 +0000
Message-ID: <533942.patch.d53d3a711536@nixpkgs.nixlore.dev>
In-Reply-To: <533942@nixpkgs.nixlore.dev>
References: <533942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533942/commits/d53d3a711536a94500f004377d25d721672ee0f6
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit e8f0b963da956fcb23520b0530a041fe10d7a43e)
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
