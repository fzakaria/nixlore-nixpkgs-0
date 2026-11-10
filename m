From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qownnotes-tui: 1.3.2 -> 1.3.4
Date: Tue, 10 Nov 2026 07:38:15 +0000
Message-ID: <585970.patch.3407f2f3e4ec@nixpkgs.nixlore.dev>
In-Reply-To: <585970@nixpkgs.nixlore.dev>
References: <585970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585970/commits/3407f2f3e4ec93ce61324d16f50fd353a4f46ae1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qo/qownnotes-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/qo/qownnotes-tui/package.nix b/pkgs/by-name/qo/qownnotes-tui/package.nix
index fe5fb43c0e94..d2061eef773e 100644
--- a/pkgs/by-name/qo/qownnotes-tui/package.nix
+++ b/pkgs/by-name/qo/qownnotes-tui/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "qownnotes-tui";
-  version = "1.3.2";
+  version = "1.3.4";
 
   __structuredAttrs = true;
 
@@ -20,10 +20,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "qownnotes";
     repo = "qownnotes-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XuVLBNtJVfr2XjbufgKnmGLjZSbPABKkZgMfjOcwAWM=";
+    hash = "sha256-87qIvN/LqAfwRAt12FFKgm7PjlGnO7tYX0YdN2yMPrs=";
   };
 
-  cargoHash = "sha256-vj5U24bH8BxGvgTpHjZMldTzQA/8ZqJQBbsaCbFVLuE=";
+  cargoHash = "sha256-MxZTHeE/1uAnf1Luzzyy1YQk85dVWjjdHPgdieMjv2s=";
 
   nativeBuildInputs = [
     installShellFiles
