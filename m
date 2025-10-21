From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] iroh: Add myself as maintainer
Date: Tue, 21 Oct 2025 15:36:18 +0000
Message-ID: <454240.patch.30b73ac77023@nixpkgs.nixlore.dev>
In-Reply-To: <454240@nixpkgs.nixlore.dev>
References: <454240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454240/commits/30b73ac770235fffc47860466071d70d4ae6ff6b
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Matthias Beyer <mail@beyermatthias.de>
---
 pkgs/by-name/ir/iroh/irohPackage.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ir/iroh/irohPackage.nix b/pkgs/by-name/ir/iroh/irohPackage.nix
index 657e51ba5162..58495cbe53f8 100644
--- a/pkgs/by-name/ir/iroh/irohPackage.nix
+++ b/pkgs/by-name/ir/iroh/irohPackage.nix
@@ -45,7 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
       mit
     ];
-    maintainers = with lib.maintainers; [ cameronfyfe ];
+    maintainers = with lib.maintainers; [ cameronfyfe matthiasbeyer ];
     mainProgram = "iroh";
   };
 })
