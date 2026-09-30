From: "Muhammad Falak R Wani" <falakreyaz@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tailcat: add @mfrw as maintainer
Date: Wed, 30 Sep 2026 02:25:43 +0000
Message-ID: <568469.patch.26b2681b164f@nixpkgs.nixlore.dev>
In-Reply-To: <568469@nixpkgs.nixlore.dev>
References: <568469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568469/commits/26b2681b164f4901ccbbc51ce10154dd59fdc77f
X-GitHub-Login: mfrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Muhammad Falak R Wani <falakreyaz@gmail.com>
---
 pkgs/by-name/ta/tailcat/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ta/tailcat/package.nix b/pkgs/by-name/ta/tailcat/package.nix
index 9c52cbf50dff..89173f2e91ac 100644
--- a/pkgs/by-name/ta/tailcat/package.nix
+++ b/pkgs/by-name/ta/tailcat/package.nix
@@ -66,7 +66,10 @@ buildGo127Module (finalAttrs: {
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
