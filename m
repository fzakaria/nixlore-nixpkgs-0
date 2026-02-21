From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] presenterm: add GaetanLepage to maintainers
Date: Sat, 21 Feb 2026 08:56:08 +0000
Message-ID: <492704.patch.340154e3daee@nixpkgs.nixlore.dev>
In-Reply-To: <492704@nixpkgs.nixlore.dev>
References: <492704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492704/commits/340154e3daee015b9976f26c53ec580c5debf2c2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/presenterm/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/pr/presenterm/package.nix b/pkgs/by-name/pr/presenterm/package.nix
index 5184dd6b3863..b0f38b74c86f 100644
--- a/pkgs/by-name/pr/presenterm/package.nix
+++ b/pkgs/by-name/pr/presenterm/package.nix
@@ -66,7 +66,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/mfontanini/presenterm/releases/tag/v${finalAttrs.version}";
     homepage = "https://github.com/mfontanini/presenterm";
     license = lib.licenses.bsd2;
-    maintainers = with lib.maintainers; [ mikaelfangel ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      mikaelfangel
+    ];
     mainProgram = "presenterm";
   };
 })
