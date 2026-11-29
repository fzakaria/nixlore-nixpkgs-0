From: "Alessandro Suha" <plarpoon@zandark.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] tutanota-desktop: add Plarpoon to maintainers
Date: Sun, 29 Nov 2026 05:33:38 +0000
Message-ID: <594894.patch.037dfc6e8c0b@nixpkgs.nixlore.dev>
In-Reply-To: <594894@nixpkgs.nixlore.dev>
References: <594894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594894/commits/037dfc6e8c0b6f3065096d524258698361b4229e
X-GitHub-Login: plarpoon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 2931dfa403356e2fa78c952c18df7ab8a44ec7b0)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index b50d74ec1bf4..674e407f2e53 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -46,7 +46,10 @@ appimageTools.wrapType2 rec {
     changelog = "https://github.com/tutao/tutanota/releases/tag/tutanota-desktop-release-${version}";
     license = lib.licenses.gpl3Only;
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
-    maintainers = with lib.maintainers; [ s0ssh ];
+    maintainers = with lib.maintainers; [
+      s0ssh
+      Plarpoon
+    ];
     mainProgram = "tutanota-desktop";
     platforms = [ "x86_64-linux" ];
   };
