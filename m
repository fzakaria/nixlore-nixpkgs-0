From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glooctl: add kamadorueda to maintainers
Date: Sat, 28 Nov 2026 02:59:21 +0000
Message-ID: <594439.patch.51dc07202881@nixpkgs.nixlore.dev>
In-Reply-To: <594439@nixpkgs.nixlore.dev>
References: <594439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594439/commits/51dc07202881b2011c3304e1fbf524e5f99f4320
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code
---
 pkgs/by-name/gl/glooctl/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gl/glooctl/package.nix b/pkgs/by-name/gl/glooctl/package.nix
index 3fa34ebad8f1..d7e867fb15c6 100644
--- a/pkgs/by-name/gl/glooctl/package.nix
+++ b/pkgs/by-name/gl/glooctl/package.nix
@@ -46,6 +46,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://docs.solo.io/gloo-edge/latest/reference/cli/glooctl/";
     changelog = "https://github.com/solo-io/gloo/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ kamadorueda ];
   };
 })
