From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] electron-mail: add BatteredBunny as maintainer
Date: Sat, 03 Jan 2026 19:28:50 +0000
Message-ID: <476676.patch.448e3df0369c@nixpkgs.nixlore.dev>
In-Reply-To: <476676@nixpkgs.nixlore.dev>
References: <476676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476676/commits/448e3df0369c8177f1e61da497ed99dec517677a
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electron-mail/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/el/electron-mail/package.nix b/pkgs/by-name/el/electron-mail/package.nix
index a430fb7c5a98..16c8bb7f2d30 100644
--- a/pkgs/by-name/el/electron-mail/package.nix
+++ b/pkgs/by-name/el/electron-mail/package.nix
@@ -38,7 +38,10 @@ let
     mainProgram = "electron-mail";
     homepage = "https://github.com/vladimiry/ElectronMail";
     license = lib.licenses.gpl3;
-    maintainers = [ lib.maintainers.princemachiavelli ];
+    maintainers = with lib.maintainers; [
+      princemachiavelli
+      BatteredBunny
+    ];
     platforms = [
       "x86_64-linux"
       "aarch64-darwin"
