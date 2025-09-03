From: "06kellyjac" <dev@j-k.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] bashdb: add jk to maintainers
Date: Wed, 03 Sep 2025 12:50:41 +0000
Message-ID: <439846.patch.879fd0c1f011@nixpkgs.nixlore.dev>
In-Reply-To: <439846@nixpkgs.nixlore.dev>
References: <439846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439846/commits/879fd0c1f0113ccc63a56d85e2484e508737e743
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ba/bashdb/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/ba/bashdb/package.nix b/pkgs/by-name/ba/bashdb/package.nix
index 0a892efc0beb..978a0b3cf094 100644
--- a/pkgs/by-name/ba/bashdb/package.nix
+++ b/pkgs/by-name/ba/bashdb/package.nix
@@ -52,6 +52,9 @@ stdenv.mkDerivation {
     '';
     license = lib.licenses.gpl2Plus;
     mainProgram = "bashdb";
+    maintainers = with lib.maintainers; [
+      jk
+    ];
     platforms = lib.platforms.linux;
   };
 }
