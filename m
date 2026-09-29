From: "jm5905938" <jm5905938@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rnr: adopt
Date: Tue, 29 Sep 2026 03:18:01 +0000
Message-ID: <568097.patch.19a9abb2774a@nixpkgs.nixlore.dev>
In-Reply-To: <568097@nixpkgs.nixlore.dev>
References: <568097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568097/commits/19a9abb2774a03159d9ca08cc04b8efd8a6953a3
X-GitHub-Login: avlnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rn/rnr/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/rn/rnr/package.nix b/pkgs/by-name/rn/rnr/package.nix
index 5092905a8ec1..6a4c9698ba67 100644
--- a/pkgs/by-name/rn/rnr/package.nix
+++ b/pkgs/by-name/rn/rnr/package.nix
@@ -23,6 +23,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/ismaelgv/rnr";
     changelog = "https://github.com/ismaelgv/rnr/blob/v${finalAttrs.version}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ jm5905938 ];
   };
 })
