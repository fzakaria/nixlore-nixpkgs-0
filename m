From: "Alan Clucas" <alan@clucas.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] argo-workflows: add joibel as maintainer
Date: Thu, 07 May 2026 20:43:35 +0000
Message-ID: <517805.patch.cd2a230462b9@nixpkgs.nixlore.dev>
In-Reply-To: <517805@nixpkgs.nixlore.dev>
References: <517805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517805/commits/cd2a230462b965ff04b05de7dc0536ba6bc37fde
X-GitHub-Login: Joibel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/argo-workflows/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ar/argo-workflows/package.nix b/pkgs/by-name/ar/argo-workflows/package.nix
index ef94087b5dfc..a8f0b6fe331a 100644
--- a/pkgs/by-name/ar/argo-workflows/package.nix
+++ b/pkgs/by-name/ar/argo-workflows/package.nix
@@ -58,7 +58,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://github.com/argoproj/argo-workflows";
     changelog = "https://github.com/argoproj/argo-workflows/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ groodt ];
+    maintainers = with lib.maintainers; [
+      groodt
+      joibel
+    ];
     platforms = lib.platforms.unix;
   };
 })
