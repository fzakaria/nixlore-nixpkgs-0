From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghatm: 1.0.0 -> 1.0.0-0
Date: Sun, 10 May 2026 06:06:38 +0000
Message-ID: <518597.patch.963e63f83a61@nixpkgs.nixlore.dev>
In-Reply-To: <518597@nixpkgs.nixlore.dev>
References: <518597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/518597/commits/963e63f83a61b1337aaad899c3c8e80208073917
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gh/ghatm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gh/ghatm/package.nix b/pkgs/by-name/gh/ghatm/package.nix
index 2adbb39e7ce5..4fec5869b4ff 100644
--- a/pkgs/by-name/gh/ghatm/package.nix
+++ b/pkgs/by-name/gh/ghatm/package.nix
@@ -9,7 +9,7 @@
 }:
 buildGoModule (finalAttrs: {
   pname = "ghatm";
-  version = "1.0.0";
+  version = "1.0.0-0";
 
   src = fetchFromGitHub {
     owner = "suzuki-shunsuke";
