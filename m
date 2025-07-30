From: "Curious" <Curious@curious.host>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] openscad-lsp: add curious to maintainers
Date: Wed, 30 Jul 2025 03:05:01 +0000
Message-ID: <429510.patch.076eb54a3d4d@nixpkgs.nixlore.dev>
In-Reply-To: <429510@nixpkgs.nixlore.dev>
References: <429510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429510/commits/076eb54a3d4d52b622003ed80a40bf82800a5ba0
X-GitHub-Login: Curious-r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openscad-lsp/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/op/openscad-lsp/package.nix b/pkgs/by-name/op/openscad-lsp/package.nix
index 2bdefa2e49c3..a3961988b61e 100644
--- a/pkgs/by-name/op/openscad-lsp/package.nix
+++ b/pkgs/by-name/op/openscad-lsp/package.nix
@@ -34,6 +34,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/Leathong/openscad-LSP";
     changelog = "https://github.com/Leathong/openscad-LSP/releases/tag/${finalAttrs.src.tag}";
     license = licenses.asl20;
-    maintainers = with maintainers; [ c-h-johnson ];
+    maintainers = with maintainers; [
+      c-h-johnson
+      curious
+    ];
   };
 })
