From: "KeksNino" <KeksNino@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] samrewritten: format with nixfmt
Date: Tue, 28 Jul 2026 18:13:32 +0000
Message-ID: <546776.patch.947d13f0f0a1@nixpkgs.nixlore.dev>
In-Reply-To: <546776@nixpkgs.nixlore.dev>
References: <546776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546776/commits/947d13f0f0a195b5585b4f510b1048382ad17122
X-GitHub-Login: KeksNino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/samrewritten/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sa/samrewritten/package.nix b/pkgs/by-name/sa/samrewritten/package.nix
index 202511e1b2c0..2d0556f0443c 100644
--- a/pkgs/by-name/sa/samrewritten/package.nix
+++ b/pkgs/by-name/sa/samrewritten/package.nix
@@ -64,7 +64,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/PaulCombal/SamRewritten";
     changelog = "https://github.com/PaulCombal/SamRewritten/releases";
     license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ ludovicopiero keksnino ];
+    maintainers = with lib.maintainers; [
+      ludovicopiero
+      keksnino
+    ];
     platforms = [ "x86_64-linux" ];
   };
 })
