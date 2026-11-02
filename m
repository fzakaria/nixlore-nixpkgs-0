From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] git-pages: add phanirithvij as maintainer
Date: Mon, 02 Nov 2026 12:32:51 +0000
Message-ID: <582216.patch.202acd98be14@nixpkgs.nixlore.dev>
In-Reply-To: <582216@nixpkgs.nixlore.dev>
References: <582216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582216/commits/202acd98be1426e5892e190f6e69f44ea4b0e05f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/gi/git-pages/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/gi/git-pages/package.nix b/pkgs/by-name/gi/git-pages/package.nix
index b249b63d0c1c..f22bd79a58b4 100644
--- a/pkgs/by-name/gi/git-pages/package.nix
+++ b/pkgs/by-name/gi/git-pages/package.nix
@@ -53,7 +53,10 @@ buildGoModule (finalAttrs: {
     homepage = "https://codeberg.org/git-pages/git-pages";
     changelog = "https://codeberg.org/git-pages/git-pages/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd0;
-    maintainers = with lib.maintainers; [ drupol ];
+    maintainers = with lib.maintainers; [
+      drupol
+      phanirithvij
+    ];
     mainProgram = "git-pages";
   };
 })
