From: "qzylinra" <qzylinra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] convertall: meta.platforms add darwin
Date: Sun, 16 Aug 2026 13:03:38 +0000
Message-ID: <553314.patch.439811739873@nixpkgs.nixlore.dev>
In-Reply-To: <553314@nixpkgs.nixlore.dev>
References: <553314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553314/commits/439811739873dc2de3e9bef9e2ffd7d9ff1dc979
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/convertall/package.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/co/convertall/package.nix b/pkgs/by-name/co/convertall/package.nix
index 4f9aad5e7384..30141c2ad482 100644
--- a/pkgs/by-name/co/convertall/package.nix
+++ b/pkgs/by-name/co/convertall/package.nix
@@ -50,6 +50,10 @@ flutter341.buildFlutterApplication rec {
     maintainers = with lib.maintainers; [
       Luflosi
     ];
-    platforms = lib.platforms.linux;
+    platforms = [
+      "aarch64-darwin"
+      "aarch64-linux"
+      "x86_64-linux"
+    ];
   };
 }
