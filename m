From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/19] hdparm: add booxter as maintainer
Date: Sat, 24 Oct 2026 05:56:43 +0000
Message-ID: <578179.patch.c89ea61528f3@nixpkgs.nixlore.dev>
In-Reply-To: <578179@nixpkgs.nixlore.dev>
References: <578179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578179/commits/c89ea61528f35b84a26421bebb0f19c7ccc3d58c
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdparm/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/hd/hdparm/package.nix b/pkgs/by-name/hd/hdparm/package.nix
index 7345bc609a17..2b418ebb2e29 100644
--- a/pkgs/by-name/hd/hdparm/package.nix
+++ b/pkgs/by-name/hd/hdparm/package.nix
@@ -24,6 +24,6 @@ stdenv.mkDerivation (finalAttrs: {
     platforms = lib.platforms.linux;
     license = lib.licenses.bsd2;
     mainProgram = "hdparm";
-    maintainers = [ ];
+    maintainers = [ lib.maintainers.booxter ];
   };
 })
