From: "Vincent Laporte" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/by-name/do/doxx/package.nix
Date: Mon, 18 Aug 2025 02:33:46 +0000
Message-ID: <434616.patch.2e3d5310cf60@nixpkgs.nixlore.dev>
In-Reply-To: <434616@nixpkgs.nixlore.dev>
References: <434616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434616/commits/2e3d5310cf6008763aa3127cf4df286c887b4b26
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: kirillrdy <kirillrdy@gmail.com>
---
 pkgs/by-name/do/doxx/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/do/doxx/package.nix b/pkgs/by-name/do/doxx/package.nix
index 7efbd043db6c..d9d25fa6824f 100644
--- a/pkgs/by-name/do/doxx/package.nix
+++ b/pkgs/by-name/do/doxx/package.nix
@@ -25,7 +25,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   passthru.updateScript = nix-update-script { };
 
   meta = {
-    description = "TUI document viewer for `docx` files";
+    description = "Terminal document viewer for .docx files";
     longDescription = ''
       `doxx` is a lightning-fast, terminal-native document viewer for
       Microsoft Word files. Built with Rust for performance and
