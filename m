From: "Victor Engmark" <victor@engmark.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] todo-txt-cli: Use new repository
Date: Sat, 14 Nov 2026 15:09:26 +0000
Message-ID: <588226.patch.38e445f7b468@nixpkgs.nixlore.dev>
In-Reply-To: <588226@nixpkgs.nixlore.dev>
References: <588226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588226/commits/38e445f7b4681e8ca612049a179651f5d89009aa
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Andreas Zweili <andreas+nixpkgs@zweili.ch>
---
 pkgs/by-name/to/todo-txt-cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/to/todo-txt-cli/package.nix b/pkgs/by-name/to/todo-txt-cli/package.nix
index 29c2d2487f6e..6f97d015d235 100644
--- a/pkgs/by-name/to/todo-txt-cli/package.nix
+++ b/pkgs/by-name/to/todo-txt-cli/package.nix
@@ -11,7 +11,7 @@ stdenv.mkDerivation {
   inherit version;
 
   src = fetchurl {
-    url = "https://github.com/ginatrapani/todo.txt-cli/releases/download/v${version}/todo.txt_cli-${version}.tar.gz";
+    url = "https://github.com/todotxt/todo.txt-cli/releases/download/v${version}/todo.txt_cli-${version}.tar.gz";
     sha256 = "sha256-07klQ0ApqsISITwQP7ZXOk+WDHTdRno++sm9mv6J0V8=";
   };
 
