From: "Sapphire" <imsapphire0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] wayvr: add me as maintainer
Date: Mon, 17 Aug 2026 19:04:46 +0000
Message-ID: <553687.patch.78afa39b98ff@nixpkgs.nixlore.dev>
In-Reply-To: <553687@nixpkgs.nixlore.dev>
References: <553687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553687/commits/78afa39b98ff72dd30ba618636ee267c4cb51b41
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 22fead9e5f259949025d49ce61d120bdf4440781)
---
 pkgs/by-name/wa/wayvr/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wa/wayvr/package.nix b/pkgs/by-name/wa/wayvr/package.nix
index 2e8abe1213b1..062ca59a90ee 100644
--- a/pkgs/by-name/wa/wayvr/package.nix
+++ b/pkgs/by-name/wa/wayvr/package.nix
@@ -134,7 +134,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       gpl3Only
       mit # wayvr-ipc
     ];
-    maintainers = with lib.maintainers; [ Scrumplex ];
+    maintainers = with lib.maintainers; [
+      Scrumplex
+      ImSapphire
+    ];
     platforms = lib.platforms.linux;
     broken = stdenv.hostPlatform.isAarch64 && withOpenVR;
     mainProgram = "wayvr";
