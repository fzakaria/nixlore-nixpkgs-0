From: "Oleksii Filonenko" <github@brightone.cloud>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] hk: add Br1ght0ne to maintainers
Date: Wed, 08 Jul 2026 15:03:25 +0000
Message-ID: <539640.patch.baf9d2b1c9a6@nixpkgs.nixlore.dev>
In-Reply-To: <539640@nixpkgs.nixlore.dev>
References: <539640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539640/commits/baf9d2b1c9a6e44cd8974321067f78acc17dc2dd
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index b22ac9c9fa35..abe884cfe875 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -74,7 +74,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://hk.jdx.dev";
     changelog = "https://github.com/jdx/hk/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ typedrat ];
+    maintainers = with lib.maintainers; [
+      typedrat
+      Br1ght0ne
+    ];
     mainProgram = "hk";
   };
 })
