From: "far-cake7739" <257163206+far-cake7739@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] whisparr: add far-cake7739 as contributor
Date: Sun, 25 Jan 2026 19:32:13 +0000
Message-ID: <483734.patch.c2958f8941bb@nixpkgs.nixlore.dev>
In-Reply-To: <483734@nixpkgs.nixlore.dev>
References: <483734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483734/commits/c2958f8941bbf556a624fb8da0e9e2efc85cc358
X-GitHub-Login: far-cake7739
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/wh/whisparr/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/wh/whisparr/package.nix b/pkgs/by-name/wh/whisparr/package.nix
index 82ee0911960c..aa334d244a90 100644
--- a/pkgs/by-name/wh/whisparr/package.nix
+++ b/pkgs/by-name/wh/whisparr/package.nix
@@ -91,6 +91,8 @@ stdenv.mkDerivation rec {
     ];
     sourceProvenance = [ lib.sourceTypes.binaryNativeCode ];
     mainProgram = "Whisparr";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [
+      far-cake7739
+    ];
   };
 }
