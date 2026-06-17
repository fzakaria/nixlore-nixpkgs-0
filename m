From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/12] gitea-actions-runner: remove superherointj from maintainers
Date: Wed, 17 Jun 2026 15:41:32 +0000
Message-ID: <532708.patch.f3e13344623a@nixpkgs.nixlore.dev>
In-Reply-To: <532708@nixpkgs.nixlore.dev>
References: <532708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532708/commits/f3e13344623a25d05561fe37a8937087eb256349
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/gitea-actions-runner/package.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/by-name/gi/gitea-actions-runner/package.nix b/pkgs/by-name/gi/gitea-actions-runner/package.nix
index 6f8dc249f6f4..4040504bdd65 100644
--- a/pkgs/by-name/gi/gitea-actions-runner/package.nix
+++ b/pkgs/by-name/gi/gitea-actions-runner/package.nix
@@ -44,9 +44,6 @@ buildGoModule (finalAttrs: {
     homepage = "https://gitea.com/gitea/runner";
     license = lib.licenses.mit;
     mainProgram = "gitea-runner";
-    maintainers = with lib.maintainers; [
-      superherointj
-      techknowlogick
-    ];
+    maintainers = with lib.maintainers; [ techknowlogick ];
   };
 })
