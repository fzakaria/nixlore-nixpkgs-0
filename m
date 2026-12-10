From: "yarncat" <git@yarncat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/13] vuetorrent: add yarn to maintainers
Date: Thu, 10 Dec 2026 17:36:09 +0000
Message-ID: <600436.patch.3d902cd1409a@nixpkgs.nixlore.dev>
In-Reply-To: <600436@nixpkgs.nixlore.dev>
References: <600436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600436/commits/3d902cd1409a66fb7c8a642e001afb033a6ecedf
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vuetorrent/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/vu/vuetorrent/package.nix b/pkgs/by-name/vu/vuetorrent/package.nix
index 1b89715f88d9..c8618656bdf2 100644
--- a/pkgs/by-name/vu/vuetorrent/package.nix
+++ b/pkgs/by-name/vu/vuetorrent/package.nix
@@ -35,6 +35,9 @@ buildNpmPackage rec {
     changelog = "https://github.com/VueTorrent/VueTorrent/releases/tag/${src.tag}";
     license = lib.licenses.gpl3Only;
     platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ redxtech ];
+    maintainers = with lib.maintainers; [
+      redxtech
+      yarn
+    ];
   };
 }
