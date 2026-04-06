From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rustpython: add miniharinn as a maintainer
Date: Mon, 06 Apr 2026 12:55:26 +0000
Message-ID: <507262.patch.fcc67667ce70@nixpkgs.nixlore.dev>
In-Reply-To: <507262@nixpkgs.nixlore.dev>
References: <507262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507262/commits/fcc67667ce70e2bd831590757bee22319f43ce22
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ru/rustpython/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ru/rustpython/package.nix b/pkgs/by-name/ru/rustpython/package.nix
index 3dcb619cb475..52eb5c782cd2 100644
--- a/pkgs/by-name/ru/rustpython/package.nix
+++ b/pkgs/by-name/ru/rustpython/package.nix
@@ -41,7 +41,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Python 3 interpreter in written Rust";
     homepage = "https://rustpython.github.io";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ prusnak ];
+    maintainers = with lib.maintainers; [
+      prusnak
+      miniharinn
+    ];
     mainProgram = "rustpython";
   };
 })
