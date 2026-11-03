From: "81reap" <prayag.bhakar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sqlpage: add _81reap to maintainers
Date: Tue, 03 Nov 2026 22:20:36 +0000
Message-ID: <582850.patch.6c7aa7b7fd16@nixpkgs.nixlore.dev>
In-Reply-To: <582850@nixpkgs.nixlore.dev>
References: <582850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582850/commits/6c7aa7b7fd167b47c644d3f5df45a8d9a33b5461
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sq/sqlpage/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sq/sqlpage/package.nix b/pkgs/by-name/sq/sqlpage/package.nix
index 4a2cf5a494e5..cca9e0fd458e 100644
--- a/pkgs/by-name/sq/sqlpage/package.nix
+++ b/pkgs/by-name/sq/sqlpage/package.nix
@@ -56,7 +56,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://sql-page.com";
     changelog = "https://github.com/sqlpage/SQLpage/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ hythera ];
+    maintainers = with lib.maintainers; [
+      _81reap
+      hythera
+    ];
     mainProgram = "sqlpage";
   };
 })
