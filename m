From: "Diogo Correia" <me@diogotc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] deadnix: add diogotcorreia as maintainer
Date: Mon, 27 Jul 2026 21:44:15 +0000
Message-ID: <546449.patch.bd755371cd1b@nixpkgs.nixlore.dev>
In-Reply-To: <546449@nixpkgs.nixlore.dev>
References: <546449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546449/commits/bd755371cd1ba5bc8a2385b866142c79262fdc1c
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
