From: "Juan Lago" <juanparati@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] Update pkgs/by-name/hu/humanshell/package.nix
Date: Thu, 08 Jan 2026 11:19:41 +0000
Message-ID: <478044.patch.969aa8b30b38@nixpkgs.nixlore.dev>
In-Reply-To: <478044@nixpkgs.nixlore.dev>
References: <478044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478044/commits/969aa8b30b3809175da170b71884ae5de2ac5e6d
X-GitHub-Login: juanparati
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Donovan Glover <donovan@dglover.co>
---
 pkgs/by-name/hu/humanshell/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hu/humanshell/package.nix b/pkgs/by-name/hu/humanshell/package.nix
index 5859033cf87a..a0a0913956dd 100644
--- a/pkgs/by-name/hu/humanshell/package.nix
+++ b/pkgs/by-name/hu/humanshell/package.nix
@@ -4,7 +4,7 @@
   rustPlatform,
 }:
 
-rustPlatform.buildRustPackage rec {
+rustPlatform.buildRustPackage (finalAttrs: {
   pname = "humanshell";
   version = "1.0.3";
 
