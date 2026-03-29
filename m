From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] gws: add miniharinn as a maintainer
Date: Sun, 29 Mar 2026 11:54:03 +0000
Message-ID: <504669.patch.55230ef40a1f@nixpkgs.nixlore.dev>
In-Reply-To: <504669@nixpkgs.nixlore.dev>
References: <504669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504669/commits/55230ef40a1faee5acb647c26d9d2fa355f49ed1
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gw/gws/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gw/gws/package.nix b/pkgs/by-name/gw/gws/package.nix
index 20d42ec07c66..eaebb821b0fb 100644
--- a/pkgs/by-name/gw/gws/package.nix
+++ b/pkgs/by-name/gw/gws/package.nix
@@ -39,6 +39,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/googleworkspace/cli/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
     mainProgram = "gws";
-    maintainers = with lib.maintainers; [ imalison ];
+    maintainers = with lib.maintainers; [
+      imalison
+      miniharinn
+    ];
   };
 })
