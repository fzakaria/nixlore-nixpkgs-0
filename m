From: "N4CH723HR3R" <n4ch7@n3831.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] emissary: fix broken meta.mainProgram
Date: Mon, 26 Jan 2026 17:55:44 +0000
Message-ID: <484096.patch.fd66ee0e43e9@nixpkgs.nixlore.dev>
In-Reply-To: <484096@nixpkgs.nixlore.dev>
References: <484096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/484096/commits/fd66ee0e43e95fd9cd323c8fcfa1bf9e5b8fd1f5
X-GitHub-Login: N4CH723HR3R
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/em/emissary/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/em/emissary/package.nix b/pkgs/by-name/em/emissary/package.nix
index 7b0e3bf7ca25..f81ae0d603df 100644
--- a/pkgs/by-name/em/emissary/package.nix
+++ b/pkgs/by-name/em/emissary/package.nix
@@ -34,7 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Rust implementation of the I2P protocol stack";
     homepage = "https://altonen.github.io/emissary/";
     license = lib.licenses.mit; # https://github.com/altonen/emissary/blob/master/LICENSE (found an apache2 as well but thats for https://github.com/altonen/emissary/commit/c4a1c849ebfceba892adce53f512f1f099721de2)
-    mainProgram = "emissary";
+    mainProgram = "emissary-cli";
     maintainers = [ lib.maintainers.N4CH723HR3R ];
   };
 })
