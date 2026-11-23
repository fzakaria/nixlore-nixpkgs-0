From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] vimPlugins.pum-vim: 2.0-unstable-2026-10-30 -> 2.1
Date: Mon, 23 Nov 2026 10:46:30 +0000
Message-ID: <592074.patch.b59e2806fb74@nixpkgs.nixlore.dev>
In-Reply-To: <592074@nixpkgs.nixlore.dev>
References: <592074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592074/commits/b59e2806fb74da39ec3166b422ecede967ea516d
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Shougo/pum.vim/tree/2.1
---
 pkgs/applications/editors/vim/plugins/generated.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/editors/vim/plugins/generated.nix b/pkgs/applications/editors/vim/plugins/generated.nix
index c4c770a8a656..f034afaf8e9a 100644
--- a/pkgs/applications/editors/vim/plugins/generated.nix
+++ b/pkgs/applications/editors/vim/plugins/generated.nix
@@ -15557,12 +15557,12 @@ final: prev: {
 
   pum-vim = buildVimPlugin {
     pname = "pum.vim";
-    version = "2.0-unstable-2026-10-30";
+    version = "2.1";
     src = fetchFromGitHub {
       owner = "Shougo";
       repo = "pum.vim";
-      rev = "5e8d57ca472e8b0cf08a1428233320dd1e1376a2";
-      hash = "sha256-h0gjT30TQv4oK7Eur/RY9gfUtWq4zj1eL/BfqFH9xK0=";
+      tag = "2.1";
+      hash = "sha256-Ip6cSTKFtsTC/s+RCn2hEnFfF7Nt6rUzDagjlL7H+Zc=";
     };
     meta.homepage = "https://github.com/Shougo/pum.vim/";
     meta.license = getLicenseFromSpdxId "MIT";
