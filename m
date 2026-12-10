From: "James Brink" <brink.james@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcp-nixos: add jamesbrink as maintainer
Date: Thu, 10 Dec 2026 18:31:05 +0000
Message-ID: <600452.patch.c886bcb6190c@nixpkgs.nixlore.dev>
In-Reply-To: <600452@nixpkgs.nixlore.dev>
References: <600452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600452/commits/c886bcb6190c3dc8fac61f33ec5b875da1499a03
X-GitHub-Login: jamesbrink
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-nixos/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mc/mcp-nixos/package.nix b/pkgs/by-name/mc/mcp-nixos/package.nix
index f2599815a844..5156ac9f2b7d 100644
--- a/pkgs/by-name/mc/mcp-nixos/package.nix
+++ b/pkgs/by-name/mc/mcp-nixos/package.nix
@@ -49,7 +49,10 @@ python3Packages.buildPythonApplication (finalAttrs: {
     homepage = "https://github.com/utensils/mcp-nixos";
     changelog = "https://github.com/utensils/mcp-nixos/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.amadejkastelic ];
+    maintainers = with lib.maintainers; [
+      amadejkastelic
+      jamesbrink
+    ];
     mainProgram = "mcp-nixos";
   };
 })
