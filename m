From: =?utf-8?q?Pablo_G=C3=B3mez?= <pablogomez@pablogomez.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 81/84] Update pkgs/by-name/op/opencode/package.nix
Date: Mon, 11 Aug 2025 07:14:50 +0000
Message-ID: <432727.patch.93be568bcd3a@nixpkgs.nixlore.dev>
In-Reply-To: <432727@nixpkgs.nixlore.dev>
References: <432727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432727/commits/93be568bcd3af4bc156c66fc2d9a512614d5057c
X-GitHub-Login: pblgomez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Thierry Delafontaine <delafthi@pm.me>
---
 pkgs/by-name/op/opencode/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/opencode/package.nix b/pkgs/by-name/op/opencode/package.nix
index 9581d742d8a2..8b80ce30b25e 100644
--- a/pkgs/by-name/op/opencode/package.nix
+++ b/pkgs/by-name/op/opencode/package.nix
@@ -5,7 +5,7 @@
   buildGoModule,
   bun,
   fetchFromGitHub,
-  makeWrapper,
+  makeBinaryWrapper,
   models-dev,
   nix-update-script,
   testers,
