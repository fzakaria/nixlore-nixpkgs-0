From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tailcat: add @mfrw as maintainer
Date: Sun, 20 Sep 2026 06:27:34 +0000
Message-ID: <565145.patch.0e92604cda2c@nixpkgs.nixlore.dev>
In-Reply-To: <565145@nixpkgs.nixlore.dev>
References: <565145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565145/commits/0e92604cda2c96a8c79df514eb8487e67bb292f8
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ta/tailcat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
index 1a405e5f0303..3c34f7a5948d 100644
--- a/pkgs/by-name/ta/tailcat/package.nix
+++ b/pkgs/by-name/ta/tailcat/package.nix
@@ -58,7 +58,10 @@ buildGo127Module (finalAttrs: {
     homepage = "https://github.com/tailscale/tailcat";
     changelog = "https://github.com/tailscale/tailcat/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ sophronesis ];
+    maintainers = with lib.maintainers; [
+      sophronesis
+      mfrw
+    ];
     mainProgram = "tailcat";
   };
 })
