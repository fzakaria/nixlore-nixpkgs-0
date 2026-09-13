From: "RumBugen" <vladislavwanner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ecs-agent: adopt
Date: Sun, 13 Sep 2026 17:07:35 +0000
Message-ID: <562955.patch.f5b9be1880ab@nixpkgs.nixlore.dev>
In-Reply-To: <562955@nixpkgs.nixlore.dev>
References: <562955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562955/commits/f5b9be1880ab2fbdd787bc4e7c741be96b05de68
X-GitHub-Login: RumBugen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ec/ecs-agent/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ec/ecs-agent/package.nix b/pkgs/by-name/ec/ecs-agent/package.nix
index 12bcca2a436a..a2e4ee21c594 100644
--- a/pkgs/by-name/ec/ecs-agent/package.nix
+++ b/pkgs/by-name/ec/ecs-agent/package.nix
@@ -32,7 +32,7 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/aws/amazon-ecs-agent/raw/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
     platforms = lib.platforms.linux;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ RumBugen ];
     mainProgram = "agent";
   };
 })
