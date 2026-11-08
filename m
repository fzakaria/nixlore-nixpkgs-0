From: "Ulysses Zhan" <UlyssesZhan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pvzge: mark broken
Date: Sun, 08 Nov 2026 01:22:15 +0000
Message-ID: <584782.patch.3fc83bafb1fa@nixpkgs.nixlore.dev>
In-Reply-To: <584782@nixpkgs.nixlore.dev>
References: <584782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584782/commits/3fc83bafb1faac5cd9d5da1938c1ae7979899da3
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ulysses Zhan <UlyssesZhan@gmail.com>
---
 pkgs/by-name/pv/pvzge/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pv/pvzge/package.nix b/pkgs/by-name/pv/pvzge/package.nix
index f46b61807207..2ee269c820b6 100644
--- a/pkgs/by-name/pv/pvzge/package.nix
+++ b/pkgs/by-name/pv/pvzge/package.nix
@@ -101,5 +101,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     maintainers = with lib.maintainers; [ ulysseszhan ];
     platforms = lib.platforms.all;
     mainProgram = "pvzge";
+    broken = true; # upstream repo is inaccessible: https://github.com/Gzh0821/pvzg_site/issues/515
   };
 })
