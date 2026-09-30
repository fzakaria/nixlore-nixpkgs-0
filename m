From: "Huayu Zhang" <zhanghuayu.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] mihomo: add levihuayuzhang as maintainer
Date: Wed, 30 Sep 2026 12:45:52 +0000
Message-ID: <568650.patch.7e93bdc56153@nixpkgs.nixlore.dev>
In-Reply-To: <568650@nixpkgs.nixlore.dev>
References: <568650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568650/commits/7e93bdc5615365380d2100946874a75b737d4d66
X-GitHub-Login: levihuayuzhang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Huayu Zhang <zhanghuayu.dev@gmail.com>
---
 pkgs/by-name/mi/mihomo/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mihomo/package.nix b/pkgs/by-name/mi/mihomo/package.nix
index 08d58af04c9f..f65d3705c1e1 100644
--- a/pkgs/by-name/mi/mihomo/package.nix
+++ b/pkgs/by-name/mi/mihomo/package.nix
@@ -42,7 +42,10 @@ buildGoModule rec {
     description = "Rule-based tunnel in Go";
     homepage = "https://github.com/MetaCubeX/mihomo/tree/Alpha";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ oluceps ];
+    maintainers = with lib.maintainers; [
+      oluceps
+      levihuayuzhang
+    ];
     mainProgram = "mihomo";
   };
 }
