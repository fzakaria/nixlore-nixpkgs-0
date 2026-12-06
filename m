From: "Evan Porter" <evanwporter@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] ocamlPackages.charon: add maintainer evanwporter
Date: Sun, 06 Dec 2026 20:01:54 +0000
Message-ID: <598431.patch.0210e41a197d@nixpkgs.nixlore.dev>
In-Reply-To: <598431@nixpkgs.nixlore.dev>
References: <598431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598431/commits/0210e41a197d134cc9c2b9e2f6772c2c4734d30e
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/ocaml-modules/charon/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/ocaml-modules/charon/default.nix b/pkgs/development/ocaml-modules/charon/default.nix
index 3876534ff57e..74117a06da43 100644
--- a/pkgs/development/ocaml-modules/charon/default.nix
+++ b/pkgs/development/ocaml-modules/charon/default.nix
@@ -54,7 +54,10 @@ buildDunePackage (finalAttrs: {
     description = "Analyze Rust crates without touching compiler internals";
     homepage = "https://github.com/AeneasVerif/charon";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      evanwporter
+    ];
     platforms = lib.platforms.all;
   };
 })
