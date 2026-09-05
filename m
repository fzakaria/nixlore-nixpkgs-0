From: "Grayson Tinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] unifly: fix license
Date: Sat, 05 Sep 2026 00:16:37 +0000
Message-ID: <560052.patch.e6a60ab59e25@nixpkgs.nixlore.dev>
In-Reply-To: <560052@nixpkgs.nixlore.dev>
References: <560052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560052/commits/e6a60ab59e2556f8dad1ba37e35393c6f4e58b03
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/un/unifly/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/un/unifly/package.nix b/pkgs/by-name/un/unifly/package.nix
index 164cc5e635f7..360272753ef9 100644
--- a/pkgs/by-name/un/unifly/package.nix
+++ b/pkgs/by-name/un/unifly/package.nix
@@ -51,7 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Elegant UniFi network management CLI & TUI - for humans and agents";
     homepage = "https://hyperb1iss.github.io/unifly";
     changelog = "https://github.com/hyperb1iss/unifly/releases/tag/v${finalAttrs.version}";
-    license = lib.licenses.apsl20;
+    license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ britter ];
     mainProgram = "unifly";
   };
