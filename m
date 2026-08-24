From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] songrec: add tomasrivera as maintainer
Date: Mon, 24 Aug 2026 13:45:16 +0000
Message-ID: <556073.patch.d91bf85246f8@nixpkgs.nixlore.dev>
In-Reply-To: <556073@nixpkgs.nixlore.dev>
References: <556073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556073/commits/d91bf85246f8b309bbf29f282fdc4f8d64887a95
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 32bc26bfeb783da6578b7516e759327f761e9b4a)
---
 pkgs/by-name/so/songrec/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/songrec/package.nix b/pkgs/by-name/so/songrec/package.nix
index 9de4c5154238..7f5cb9c1b525 100644
--- a/pkgs/by-name/so/songrec/package.nix
+++ b/pkgs/by-name/so/songrec/package.nix
@@ -57,7 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     homepage = "https://github.com/marin-m/SongRec";
     license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ tcbravo ];
+    maintainers = with lib.maintainers; [
+      tcbravo
+      tomasrivera
+    ];
     mainProgram = "songrec";
   };
 })
