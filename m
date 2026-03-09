From: "Charlotte Hartmann Paludo" <git@charlotteharludo.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] snphost: add charludo to maintainers
Date: Mon, 09 Mar 2026 14:42:06 +0000
Message-ID: <498247.patch.958142365cd2@nixpkgs.nixlore.dev>
In-Reply-To: <498247@nixpkgs.nixlore.dev>
References: <498247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/498247/commits/958142365cd2edfdd86eae75b050d4a7d22db45f
X-GitHub-Login: charludo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sn/snphost/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/sn/snphost/package.nix b/pkgs/by-name/sn/snphost/package.nix
index 76500b902195..8d6566fdffad 100644
--- a/pkgs/by-name/sn/snphost/package.nix
+++ b/pkgs/by-name/sn/snphost/package.nix
@@ -57,7 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/virtee/snphost/";
     changelog = "https://github.com/virtee/snphost/releases/tag/v${finalAttrs.version}";
     license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [ katexochen ];
+    maintainers = with lib.maintainers; [
+      katexochen
+      charludo
+    ];
     mainProgram = "snphost";
     platforms = [ "x86_64-linux" ];
   };
