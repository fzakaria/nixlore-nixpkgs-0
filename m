From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gate: 0.82.3 -> 0.83.4
Date: Wed, 02 Dec 2026 20:12:30 +0000
Message-ID: <596787.patch.c728a1240df5@nixpkgs.nixlore.dev>
In-Reply-To: <596787@nixpkgs.nixlore.dev>
References: <596787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596787/commits/c728a1240df558c11188f1d3682e1b7ed5be15c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gate/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gate/package.nix b/pkgs/by-name/ga/gate/package.nix
index 818690c08eab..4158f87bbb77 100644
--- a/pkgs/by-name/ga/gate/package.nix
+++ b/pkgs/by-name/ga/gate/package.nix
@@ -7,13 +7,13 @@
 
 buildGoModule (finalAttrs: {
   pname = "gate";
-  version = "0.82.3";
+  version = "0.83.4";
 
   src = fetchFromGitHub {
     owner = "minekube";
     repo = "gate";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iD2IbmhEOweBqbnX1oEfn5YjlnS/Ay5/IyxkOQ6W/dc=";
+    hash = "sha256-V5A3RjiZ3D0qd3Ki1h/TC/8GouMTO+QFLNDbF0ZZNnY=";
   };
 
   # go mod vendor fails on geyserlite and vialite: their optional //go:embed assets
