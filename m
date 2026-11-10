From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] daikhan: adopt
Date: Tue, 10 Nov 2026 04:07:24 +0000
Message-ID: <585905.patch.c4eb890a00a1@nixpkgs.nixlore.dev>
In-Reply-To: <585905@nixpkgs.nixlore.dev>
References: <585905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585905/commits/c4eb890a00a14f456a7d1f1e3621599b670398cc
X-GitHub-Login: samirbgno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/da/daikhan/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/da/daikhan/package.nix b/pkgs/by-name/da/daikhan/package.nix
index a5eddab39b9a..1546f2658135 100644
--- a/pkgs/by-name/da/daikhan/package.nix
+++ b/pkgs/by-name/da/daikhan/package.nix
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://gitlab.com/daikhan/daikhan";
     changelog = "https://gitlab.com/daikhan/daikhan/-/blob/${finalAttrs.version}/NEWS";
     license = lib.licenses.agpl3Only;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ samirbgno ];
     mainProgram = "daikhan";
     platforms = lib.platforms.linux;
   };
