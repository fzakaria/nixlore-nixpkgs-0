From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] go-critic: drop katexochen as maintainer
Date: Thu, 27 Aug 2026 10:25:12 +0000
Message-ID: <557003.patch.34c0a52b553a@nixpkgs.nixlore.dev>
In-Reply-To: <557003@nixpkgs.nixlore.dev>
References: <557003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557003/commits/34c0a52b553a8b0164b0b00ce900dcdce755ca74
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/by-name/go/go-critic/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/go/go-critic/package.nix b/pkgs/by-name/go/go-critic/package.nix
index af6de6fbfc9d..3768546a7bd5 100644
--- a/pkgs/by-name/go/go-critic/package.nix
+++ b/pkgs/by-name/go/go-critic/package.nix
@@ -44,6 +44,6 @@ buildGoModule (finalAttrs: {
     changelog = "https://github.com/go-critic/go-critic/releases/tag/${finalAttrs.src.rev}";
     license = lib.licenses.mit;
     mainProgram = "gocritic";
-    maintainers = with lib.maintainers; [ katexochen ];
+    maintainers = [ ];
   };
 })
