From: "r-xyz" <100710244+r-xyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] ideamaker: added r-xyz as maintainer
Date: Fri, 16 Oct 2026 16:56:26 +0000
Message-ID: <574909.patch.dd395adf9aa8@nixpkgs.nixlore.dev>
In-Reply-To: <574909@nixpkgs.nixlore.dev>
References: <574909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574909/commits/dd395adf9aa8e1eb0c047cf8d577a604d5e65097
X-GitHub-Login: r-xyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 87d5ec1880a5620ef8513f636e04683898c1636a)
---
 pkgs/by-name/id/ideamaker/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/id/ideamaker/package.nix b/pkgs/by-name/id/ideamaker/package.nix
index a341ea71ad78..4a43d157cdac 100644
--- a/pkgs/by-name/id/ideamaker/package.nix
+++ b/pkgs/by-name/id/ideamaker/package.nix
@@ -151,7 +151,10 @@ stdenv.mkDerivation {
     homepage = "https://www.raise3d.com/ideamaker/";
     license = lib.licenses.unfree;
     mainProgram = "ideamaker";
-    maintainers = with lib.maintainers; [ cjshearer ];
+    maintainers = with lib.maintainers; [
+      cjshearer
+      r-xyz
+    ];
     platforms = [ "x86_64-linux" ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
   };
