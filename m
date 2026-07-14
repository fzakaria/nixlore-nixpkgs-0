From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] flytectl: add ethancedwards8 as maintainer
Date: Tue, 14 Jul 2026 06:56:22 +0000
Message-ID: <541717.patch.5b705a1329bc@nixpkgs.nixlore.dev>
In-Reply-To: <541717@nixpkgs.nixlore.dev>
References: <541717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541717/commits/5b705a1329bcf87726270583abcdf9e557c62ac7
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/fl/flytectl/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/fl/flytectl/package.nix b/pkgs/by-name/fl/flytectl/package.nix
index 3ade4a01878d..f89e4029172f 100644
--- a/pkgs/by-name/fl/flytectl/package.nix
+++ b/pkgs/by-name/fl/flytectl/package.nix
@@ -54,7 +54,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://flyte.org/";
     changelog = "https://github.com/flyteorg/flyte/releases/tag/flytectl%2Fv${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.mcuste ];
+    maintainers = [
+      lib.maintainers.mcuste
+      lib.maintainers.ethancedwards8
+    ];
     mainProgram = "flytectl";
     platforms = lib.platforms.unix;
   };
