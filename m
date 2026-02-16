From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smfh: adopt by upstream team
Date: Mon, 16 Feb 2026 12:35:59 +0000
Message-ID: <491022.patch.04536ce3fd06@nixpkgs.nixlore.dev>
In-Reply-To: <491022@nixpkgs.nixlore.dev>
References: <491022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491022/commits/04536ce3fd0694b95888d52f605bd3d1f239a41e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 51f8f8496c8aae70ab4a374f5861a3e4baf12f48)
---
 pkgs/by-name/sm/smfh/package.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/sm/smfh/package.nix b/pkgs/by-name/sm/smfh/package.nix
index 0ef31c4535b0..053ab07a4531 100644
--- a/pkgs/by-name/sm/smfh/package.nix
+++ b/pkgs/by-name/sm/smfh/package.nix
@@ -21,10 +21,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Sleek Manifest File Handler";
     homepage = "https://github.com/feel-co/smfh";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [
-      arthsmn
-      gerg-l
-    ];
+    maintainers = [ lib.maintainers.arthsmn ];
+    teams = [ lib.teams.feel-co ];
     mainProgram = "smfh";
   };
 })
