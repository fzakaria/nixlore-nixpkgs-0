From: "Filip Czaplicki" <github@starsep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] csvlens: add starsep to maintainers
Date: Sun, 08 Mar 2026 11:52:17 +0000
Message-ID: <497879.patch.eddbbd5ec8db@nixpkgs.nixlore.dev>
In-Reply-To: <497879@nixpkgs.nixlore.dev>
References: <497879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497879/commits/eddbbd5ec8dbdedfccbc92686729db5adc2ffec8
X-GitHub-Login: starsep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cs/csvlens/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/cs/csvlens/package.nix b/pkgs/by-name/cs/csvlens/package.nix
index f456468c014e..4c60bea43a52 100644
--- a/pkgs/by-name/cs/csvlens/package.nix
+++ b/pkgs/by-name/cs/csvlens/package.nix
@@ -26,7 +26,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/YS-L/csvlens";
     changelog = "https://github.com/YS-L/csvlens/blob/${finalAttrs.src.rev}/CHANGELOG.md";
     license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ natsukium ];
+    maintainers = with lib.maintainers; [
+      natsukium
+      starsep
+    ];
     mainProgram = "csvlens";
   };
 })
