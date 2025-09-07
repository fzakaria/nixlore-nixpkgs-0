From: =?utf-8?q?Federico_Dami=C3=A1n_Schonborn?= <federicoschonborn@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/10] biplanes-revival: remove federicoschonborn from maintainers
Date: Sun, 07 Sep 2025 19:06:32 +0000
Message-ID: <441011.patch.9e2cbbfbf7f6@nixpkgs.nixlore.dev>
In-Reply-To: <441011@nixpkgs.nixlore.dev>
References: <441011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441011/commits/9e2cbbfbf7f6b37fd0ed6028e076a8e86d7382a5
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Federico Damián Schonborn <federicoschonborn@disroot.org>
---
 pkgs/by-name/bi/biplanes-revival/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/bi/biplanes-revival/package.nix b/pkgs/by-name/bi/biplanes-revival/package.nix
index a666de6ec8b3..4a04c5e35df2 100644
--- a/pkgs/by-name/bi/biplanes-revival/package.nix
+++ b/pkgs/by-name/bi/biplanes-revival/package.nix
@@ -69,6 +69,6 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/regular-dev/biplanes-revival/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ federicoschonborn ];
+    maintainers = with lib.maintainers; [ ];
   };
 })
