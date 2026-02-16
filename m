From: "daskladas" <xvzrsm@tutanota.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixmate: add daskladas to maintainers
Date: Mon, 16 Feb 2026 17:26:18 +0000
Message-ID: <491102.patch.fa0a60e97b9c@nixpkgs.nixlore.dev>
In-Reply-To: <491102@nixpkgs.nixlore.dev>
References: <491102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491102/commits/fa0a60e97b9cabbd916b31820c67e1bb35f61b4b
X-GitHub-Login: daskladas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixmate/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ni/nixmate/package.nix b/pkgs/by-name/ni/nixmate/package.nix
index 0430c64b7cf0..7048a1e54164 100644
--- a/pkgs/by-name/ni/nixmate/package.nix
+++ b/pkgs/by-name/ni/nixmate/package.nix
@@ -28,7 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/daskladas/nixmate";
     changelog = "https://github.com/daskladas/nixmate/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      daskladas
+    ];
     mainProgram = "nixmate";
   };
 })
