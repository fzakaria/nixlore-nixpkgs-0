From: "Kevin Amado" <kamadorueda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cf-terraforming: add kamadorueda to maintainers
Date: Sat, 31 Oct 2026 20:13:11 +0000
Message-ID: <581518.patch.bd497ab5bf4a@nixpkgs.nixlore.dev>
In-Reply-To: <581518@nixpkgs.nixlore.dev>
References: <581518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581518/commits/bd497ab5bf4a8f0c24adfeaa349ae6ceeee10835
X-GitHub-Login: kamadorueda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-sonnet-5-5)
---
 pkgs/by-name/cf/cf-terraforming/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cf/cf-terraforming/package.nix b/pkgs/by-name/cf/cf-terraforming/package.nix
index f682cd33d9cf..cdff3906c362 100644
--- a/pkgs/by-name/cf/cf-terraforming/package.nix
+++ b/pkgs/by-name/cf/cf-terraforming/package.nix
@@ -46,7 +46,10 @@ buildGo127Module (finalAttrs: {
     description = "Command line utility to facilitate terraforming your existing Cloudflare resources";
     homepage = "https://github.com/cloudflare/cf-terraforming/";
     license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ benley ];
+    maintainers = with lib.maintainers; [
+      benley
+      kamadorueda
+    ];
     mainProgram = "cf-terraforming";
   };
 })
