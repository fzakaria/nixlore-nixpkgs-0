From: "Piotr Kwiecinski" <2151333+piotrkwiecinski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] phpPackages.psalm: remove patka from maintainers
Date: Fri, 27 Nov 2026 14:44:56 +0000
Message-ID: <594206.patch.7be87c264fa4@nixpkgs.nixlore.dev>
In-Reply-To: <594206@nixpkgs.nixlore.dev>
References: <594206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594206/commits/7be87c264fa46c566afab4746624f80d15d3b5bc
X-GitHub-Login: piotrkwiecinski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
