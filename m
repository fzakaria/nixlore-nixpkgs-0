From: "Lucas Andreussi" <lucasandreussi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] maintainers: add landreussi
Date: Fri, 27 Mar 2026 00:44:38 +0000
Message-ID: <503907.patch.8741e1d36f77@nixpkgs.nixlore.dev>
In-Reply-To: <503907@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907/commits/8741e1d36f77cbdc54ab5d59159c466b1ac25bbc
X-GitHub-Login: landreussi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 maintainers/maintainer-list.nix            | 6 ++++++
 pkgs/by-name/fs/fs-watcher-lsp/package.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index fc575a99684a..7252e0d9b93a 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14877,6 +14877,12 @@
     githubId = 61395246;
     name = "Lampros Pitsillos";
   };
+  landreussi = {
+    email = "lucasandreussi@gmail.com";
+    github = "landreussi";
+    githubId = 5938518;
+    name = "Lucas Andreussi";
+  };
   langsjo = {
     name = "langsjo";
     github = "langsjo";
diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
index cfcb8abcc00a..43c7b556e805 100644
--- a/pkgs/by-name/fs/fs-watcher-lsp/package.nix
+++ b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
@@ -38,7 +38,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       mit
       asl20
     ];
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ landreussi ];
     mainProgram = "fs_watcher_lsp";
   };
 })
