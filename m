From: "Moraxyc" <i@qaq.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cliproxyapi: add moraxyc as maintainer
Date: Sun, 01 Nov 2026 06:25:04 +0000
Message-ID: <581661.patch.6ea313c8bfbe@nixpkgs.nixlore.dev>
In-Reply-To: <581661@nixpkgs.nixlore.dev>
References: <581661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581661/commits/6ea313c8bfbe676e47676e2e6a668eda506653a2
X-GitHub-Login: Moraxyc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cl/cliproxyapi/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cl/cliproxyapi/package.nix b/pkgs/by-name/cl/cliproxyapi/package.nix
index 48a655d3ec7f..4b1f9fc9dd0d 100644
--- a/pkgs/by-name/cl/cliproxyapi/package.nix
+++ b/pkgs/by-name/cl/cliproxyapi/package.nix
@@ -50,7 +50,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/router-for-me/CLIProxyAPI";
     changelog = "https://github.com/router-for-me/CLIProxyAPI/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ anish ];
+    maintainers = with lib.maintainers; [
+      anish
+      moraxyc
+    ];
     mainProgram = "cliproxyapi";
   };
 })
