From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gubbi-font: add pancaek to maintainers
Date: Thu, 14 May 2026 02:06:31 +0000
Message-ID: <519979.patch.4396720d805e@nixpkgs.nixlore.dev>
In-Reply-To: <519979@nixpkgs.nixlore.dev>
References: <519979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519979/commits/4396720d805e8a8ca2dca163381fd02bdfab8eb6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gu/gubbi-font/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gu/gubbi-font/package.nix b/pkgs/by-name/gu/gubbi-font/package.nix
index 01363676a7d3..0841242b1b7f 100644
--- a/pkgs/by-name/gu/gubbi-font/package.nix
+++ b/pkgs/by-name/gu/gubbi-font/package.nix
@@ -34,6 +34,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Kannada font";
+    maintainers = with lib.maintainers; [ pancaek ];
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
