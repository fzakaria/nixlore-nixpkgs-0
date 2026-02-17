From: =?utf-8?q?Moritz_B=C3=B6hme?= <github@moritz.place>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mautrix-discord: remove MoritzBoehme from maintainers
Date: Tue, 17 Feb 2026 19:25:49 +0000
Message-ID: <491474.patch.c9396e7a22cb@nixpkgs.nixlore.dev>
In-Reply-To: <491474@nixpkgs.nixlore.dev>
References: <491474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491474/commits/c9396e7a22cbd3e7952ac812751be0436aeedee7
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mautrix-discord/package.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/by-name/ma/mautrix-discord/package.nix b/pkgs/by-name/ma/mautrix-discord/package.nix
index c6d5939c2221..ac96008951b2 100644
--- a/pkgs/by-name/ma/mautrix-discord/package.nix
+++ b/pkgs/by-name/ma/mautrix-discord/package.nix
@@ -43,7 +43,6 @@ buildGoModule rec {
     changelog = "https://github.com/mautrix/discord/blob/${src.rev}/CHANGELOG.md";
     license = lib.licenses.agpl3Only;
     maintainers = with lib.maintainers; [
-      MoritzBoehme
       sumnerevans
     ];
     mainProgram = "mautrix-discord";
