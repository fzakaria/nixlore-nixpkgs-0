From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mighty-mike: add iedame to maintainers
Date: Mon, 30 Nov 2026 17:17:59 +0000
Message-ID: <595676.patch.70ba7eea6bca@nixpkgs.nixlore.dev>
In-Reply-To: <595676@nixpkgs.nixlore.dev>
References: <595676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595676/commits/70ba7eea6bca43cc029ab037c31d9c87d9b905d9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/mi/mighty-mike/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/mi/mighty-mike/package.nix b/pkgs/by-name/mi/mighty-mike/package.nix
index 0b59460c865f..24aa392a7d54 100644
--- a/pkgs/by-name/mi/mighty-mike/package.nix
+++ b/pkgs/by-name/mi/mighty-mike/package.nix
@@ -59,7 +59,10 @@ stdenv.mkDerivation {
     homepage = "https://jorio.itch.io/mightymike";
     license = lib.licenses.cc-by-nc-sa-40;
     mainProgram = "MightyMike";
-    maintainers = with lib.maintainers; [ nateeag ];
+    maintainers = with lib.maintainers; [
+      iedame
+      nateeag
+    ];
     platforms = lib.platforms.linux;
   };
 }
