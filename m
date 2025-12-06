From: =?utf-8?q?=C3=A9clairevoyant?= <848000+eclairevoyant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] smfh: adopt by upstream team
Date: Sat, 06 Dec 2025 08:22:16 +0000
Message-ID: <468360.patch.51f8f8496c8a@nixpkgs.nixlore.dev>
In-Reply-To: <468360@nixpkgs.nixlore.dev>
References: <468360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468360/commits/51f8f8496c8aae70ab4a374f5861a3e4baf12f48
X-GitHub-Login: eclairevoyant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
