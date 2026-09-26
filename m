From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cambia: 0-unstable-2025-03-07 -> 0.2.1
Date: Sat, 26 Sep 2026 02:14:40 +0000
Message-ID: <567035.patch.46f46a8b33f5@nixpkgs.nixlore.dev>
In-Reply-To: <567035@nixpkgs.nixlore.dev>
References: <567035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567035/commits/46f46a8b33f5375a980a9cd1efc2927649ec1df2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ca/cambia/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ca/cambia/package.nix b/pkgs/by-name/ca/cambia/package.nix
index 3ce48cbbb013..efce5768170f 100644
--- a/pkgs/by-name/ca/cambia/package.nix
+++ b/pkgs/by-name/ca/cambia/package.nix
@@ -11,7 +11,7 @@
   rustPlatform,
 }:
 let
-  version = "0-unstable-2025-03-07";
+  version = "0.2.1";
 
   src = fetchFromGitHub {
     owner = "arg274";
