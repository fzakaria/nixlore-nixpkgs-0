From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tutanota-desktop: add Plarpoon to maintainers
Date: Fri, 27 Nov 2026 13:31:40 +0000
Message-ID: <594095.patch.2931dfa40335@nixpkgs.nixlore.dev>
In-Reply-To: <594095@nixpkgs.nixlore.dev>
References: <594095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594095/commits/2931dfa403356e2fa78c952c18df7ab8a44ec7b0
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
