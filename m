From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tutanota-desktop: add Plarpoon to maintainers
Date: Sat, 28 Nov 2026 20:31:57 +0000
Message-ID: <594703.patch.6724ad6f9ebb@nixpkgs.nixlore.dev>
In-Reply-To: <594703@nixpkgs.nixlore.dev>
References: <594703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594703/commits/6724ad6f9ebbf92178717ceaa8b2824a884c9021
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2931dfa403356e2fa78c952c18df7ab8a44ec7b0)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index f44e52240769..7ce89e3743ac 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -29,7 +29,10 @@ let
     changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ s0ssh ];
+    maintainers = with lib.maintainers; [
+      s0ssh
+      Plarpoon
+    ];
     mainProgram = "tutanota-desktop";
     platforms = lib.platforms.darwin ++ [ "x86_64-linux" ];
   };
