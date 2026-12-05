From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uhexen2: add iedame to maintainers
Date: Sat, 05 Dec 2026 08:53:31 +0000
Message-ID: <597850.patch.e1be74ec6321@nixpkgs.nixlore.dev>
In-Reply-To: <597850@nixpkgs.nixlore.dev>
References: <597850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597850/commits/e1be74ec6321b09d51f708d02e9b2b47dc1f1106
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/uh/uhexen2/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/uh/uhexen2/package.nix b/pkgs/by-name/uh/uhexen2/package.nix
index 3522fb5421b6..639fb0fde47c 100644
--- a/pkgs/by-name/uh/uhexen2/package.nix
+++ b/pkgs/by-name/uh/uhexen2/package.nix
@@ -110,7 +110,10 @@ stdenv.mkDerivation {
     '';
     homepage = "https://uhexen2.sourceforge.net/";
     license = lib.licenses.gpl2Plus;
-    maintainers = with lib.maintainers; [ xdhampus ];
+    maintainers = with lib.maintainers; [
+      iedame
+      xdhampus
+    ];
     platforms = lib.platforms.all;
   };
 }
