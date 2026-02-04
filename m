From: "Linus Benjamin Warnatz" <linus@libewa.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] badgemagic-rs: change meta.mainProgram
Date: Wed, 04 Feb 2026 08:10:33 +0000
Message-ID: <486849.patch.e907efb85409@nixpkgs.nixlore.dev>
In-Reply-To: <486849@nixpkgs.nixlore.dev>
References: <486849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486849/commits/e907efb8540962150f52fd5e051603feebd6e5a7
X-GitHub-Login: libewa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The executable should be (according to upstream) and is (as evident by the program not running on current nixpkgs) called `badgemagic`, without the `-rs` suffix.
---
 pkgs/by-name/ba/badgemagic-rs/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ba/badgemagic-rs/package.nix b/pkgs/by-name/ba/badgemagic-rs/package.nix
index 40b18e765ed5..028882981ea4 100644
--- a/pkgs/by-name/ba/badgemagic-rs/package.nix
+++ b/pkgs/by-name/ba/badgemagic-rs/package.nix
@@ -36,6 +36,6 @@ rustPlatform.buildRustPackage {
     homepage = "https://github.com/fossasia/badgemagic-rs";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ matthewcroughan ];
-    mainProgram = "badgemagic-rs";
+    mainProgram = "badgemagic";
   };
 }
