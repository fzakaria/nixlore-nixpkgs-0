From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/8] opendungeons: add iedame to maintainers
Date: Wed, 02 Dec 2026 18:49:42 +0000
Message-ID: <596757.patch.63862088b504@nixpkgs.nixlore.dev>
In-Reply-To: <596757@nixpkgs.nixlore.dev>
References: <596757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596757/commits/63862088b5049c934a9bc8013eea9dd6d6ba7ef9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/op/opendungeons/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/op/opendungeons/package.nix b/pkgs/by-name/op/opendungeons/package.nix
index 6ec3341720a7..09b2e2493950 100644
--- a/pkgs/by-name/op/opendungeons/package.nix
+++ b/pkgs/by-name/op/opendungeons/package.nix
@@ -89,6 +89,7 @@ stdenv.mkDerivation {
       ofl
       cc-by-30
     ];
+    maintainers = with lib.maintainers; [ iedame ];
     platforms = lib.platforms.linux;
   };
 }
