From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.psalm: remove patka from maintainers
Date: Fri, 27 Nov 2026 15:22:30 +0000
Message-ID: <594224.patch.77cbf74ac517@nixpkgs.nixlore.dev>
In-Reply-To: <594224@nixpkgs.nixlore.dev>
References: <594224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594224/commits/77cbf74ac517e3c9071f56e7a67945cd9c1ade57
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7be87c264fa46c566afab4746624f80d15d3b5bc)
---
 pkgs/development/php-packages/psalm/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/php-packages/psalm/default.nix b/pkgs/development/php-packages/psalm/default.nix
index 561ed80044ad..40ff5a7e91e7 100644
--- a/pkgs/development/php-packages/psalm/default.nix
+++ b/pkgs/development/php-packages/psalm/default.nix
@@ -49,9 +49,6 @@ php.buildComposerProject2 (finalAttrs: {
     homepage = "https://github.com/vimeo/psalm";
     license = lib.licenses.mit;
     mainProgram = "psalm";
-    maintainers = with lib.maintainers; [
-      patka
-      piotrkwiecinski
-    ];
+    maintainers = with lib.maintainers; [ piotrkwiecinski ];
   };
 })
