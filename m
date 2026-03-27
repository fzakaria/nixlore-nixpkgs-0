From: "Lucas Andreussi" <lucasandreussi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fs-watcher-lsp: add `__structuredAttrs`
Date: Fri, 27 Mar 2026 00:44:39 +0000
Message-ID: <503907.patch.54d7fa089bb2@nixpkgs.nixlore.dev>
In-Reply-To: <503907@nixpkgs.nixlore.dev>
References: <503907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503907/commits/54d7fa089bb21c6e1482bfbdf24334a586fb6e2f
X-GitHub-Login: landreussi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fs/fs-watcher-lsp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fs/fs-watcher-lsp/package.nix b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
index 43c7b556e805..fee31476a362 100644
--- a/pkgs/by-name/fs/fs-watcher-lsp/package.nix
+++ b/pkgs/by-name/fs/fs-watcher-lsp/package.nix
@@ -10,6 +10,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fs-watcher-lsp";
   version = "0.1.0";
 
+  __structuredAttrs = true;
+
   src = fetchCrate {
     version = finalAttrs.version;
     crateName = "fs_watcher_lsp";
