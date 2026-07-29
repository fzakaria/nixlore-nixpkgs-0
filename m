From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] deadnix: add diogotcorreia as maintainer
Date: Wed, 29 Jul 2026 22:42:01 +0000
Message-ID: <547236.patch.3a7ded692578@nixpkgs.nixlore.dev>
In-Reply-To: <547236@nixpkgs.nixlore.dev>
References: <547236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547236/commits/3a7ded692578eb2b4ef90c008f5f8e139a43303c
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit bd755371cd1ba5bc8a2385b866142c79262fdc1c)
---
 pkgs/by-name/de/deadnix/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/de/deadnix/package.nix b/pkgs/by-name/de/deadnix/package.nix
index caf7a3d9f83a..f219eda23b08 100644
--- a/pkgs/by-name/de/deadnix/package.nix
+++ b/pkgs/by-name/de/deadnix/package.nix
@@ -27,6 +27,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/astro/deadnix";
     license = lib.licenses.gpl3Only;
     mainProgram = "deadnix";
-    maintainers = with lib.maintainers; [ astro ];
+    maintainers = with lib.maintainers; [
+      astro
+      diogotcorreia
+    ];
   };
 })
