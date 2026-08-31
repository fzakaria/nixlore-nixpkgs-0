From: "Fijxu" <fijxu@nadeko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] inv-sig-helper: add fijxu as maintainer
Date: Mon, 31 Aug 2026 19:52:49 +0000
Message-ID: <558518.patch.c1437a567717@nixpkgs.nixlore.dev>
In-Reply-To: <558518@nixpkgs.nixlore.dev>
References: <558518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558518/commits/c1437a567717f5411a2d6217d8fffafacef1ee34
X-GitHub-Login: Fijxu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/inv-sig-helper/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/in/inv-sig-helper/package.nix b/pkgs/by-name/in/inv-sig-helper/package.nix
index 99cec84e735e..b83bb4ee1e5d 100644
--- a/pkgs/by-name/in/inv-sig-helper/package.nix
+++ b/pkgs/by-name/in/inv-sig-helper/package.nix
@@ -46,7 +46,10 @@ rustPlatform.buildRustPackage {
     description = "Rust service that decrypts YouTube signatures and manages player information";
     homepage = "https://github.com/iv-org/inv_sig_helper";
     license = lib.licenses.agpl3Only;
-    maintainers = with lib.maintainers; [ GaetanLepage ];
+    maintainers = with lib.maintainers; [
+      GaetanLepage
+      Fijxu
+    ];
     mainProgram = "inv_sig_helper_rust";
   };
 }
