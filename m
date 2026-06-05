From: "Tomas Rivera" <tomas.riveral@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/6] songrec: add tomasrivera as maintainer
Date: Fri, 05 Jun 2026 10:58:50 +0000
Message-ID: <528351.patch.32bc26bfeb78@nixpkgs.nixlore.dev>
In-Reply-To: <528351@nixpkgs.nixlore.dev>
References: <528351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528351/commits/32bc26bfeb783da6578b7516e759327f761e9b4a
X-GitHub-Login: tomasriveral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
