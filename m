From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] scs: add GaetanLepage to maintainers
Date: Sat, 05 Sep 2026 20:49:52 +0000
Message-ID: <560323.patch.3ca9cb90ca7e@nixpkgs.nixlore.dev>
In-Reply-To: <560323@nixpkgs.nixlore.dev>
References: <560323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560323/commits/3ca9cb90ca7eaf5820bb63be8d32f88b1ff0fc1f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sc/scs/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/sc/scs/package.nix b/pkgs/by-name/sc/scs/package.nix
index 75afc48f978b..51e4096cbda0 100644
--- a/pkgs/by-name/sc/scs/package.nix
+++ b/pkgs/by-name/sc/scs/package.nix
@@ -65,5 +65,8 @@ stdenv.mkDerivation (finalAttrs: {
     changelog = "https://github.com/cvxgrp/scs/releases/tag/${finalAttrs.version}";
     license = lib.licenses.mit;
     platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+    ];
   };
 })
