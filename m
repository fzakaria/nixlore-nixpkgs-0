From: "Baptiste Girardeau" <contact@bgirardeau.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] macmon: add baptiste0928 as maintainer
Date: Sun, 15 Nov 2026 20:19:38 +0000
Message-ID: <588731.patch.e6c8232c43f2@nixpkgs.nixlore.dev>
In-Reply-To: <588731@nixpkgs.nixlore.dev>
References: <588731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588731/commits/e6c8232c43f21ab6c95b56887289384ff20f40ad
X-GitHub-Login: baptiste0928
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/macmon/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ma/macmon/package.nix b/pkgs/by-name/ma/macmon/package.nix
index a25ecd2ffce1..4d0d2b6f9848 100644
--- a/pkgs/by-name/ma/macmon/package.nix
+++ b/pkgs/by-name/ma/macmon/package.nix
@@ -38,7 +38,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/vladkens/macmon/releases/tag/${finalAttrs.src.tag}";
     platforms = [ "aarch64-darwin" ];
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ schrobingus ];
+    maintainers = with lib.maintainers; [
+      baptiste0928
+      schrobingus
+    ];
     mainProgram = "macmon";
   };
 })
