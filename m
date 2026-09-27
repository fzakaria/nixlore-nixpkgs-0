From: "Sefa Eyeoglu" <contact@scrumplex.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] doc/treewide: use channels.nixos.org instead of GitHub tarballs
Date: Sun, 27 Sep 2026 08:23:57 +0000
Message-ID: <567374.patch.6b896a5a8c88@nixpkgs.nixlore.dev>
In-Reply-To: <567374@nixpkgs.nixlore.dev>
References: <567374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567374/commits/6b896a5a8c881b85a8e2a58376ef02f77ad88722
X-GitHub-Login: Scrumplex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Sefa Eyeoglu <contact@scrumplex.net>
---
 doc/getting-started/dev-environments.md      | 4 ++--
 doc/getting-started/first-package.chapter.md | 2 +-
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/doc/getting-started/dev-environments.md b/doc/getting-started/dev-environments.md
index 4b85ed40733a..e63124fd6ede 100644
--- a/doc/getting-started/dev-environments.md
+++ b/doc/getting-started/dev-environments.md
@@ -5,7 +5,7 @@ Create a `shell.nix` with the following:
 ```nix
 # shell.nix
 let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
+  nixpkgs = fetchTarball "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
   pkgs = import nixpkgs { };
 in
 pkgs.mkShell {
@@ -25,7 +25,7 @@ nix-shell
 This activates your `shell.nix` and you should see:
 
 ```sh
-unpacking 'https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz' into the Git cache...
+unpacking 'https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst' into the Git cache...
 Welcome in your nix shell
 ```
 
diff --git a/doc/getting-started/first-package.chapter.md b/doc/getting-started/first-package.chapter.md
index 19a8583fea79..7a4ce105d9a3 100644
--- a/doc/getting-started/first-package.chapter.md
+++ b/doc/getting-started/first-package.chapter.md
@@ -53,7 +53,7 @@ Pin Nixpkgs and call the package from `default.nix`:
 ```nix
 # default.nix
 let
-  nixpkgs = fetchTarball "https://github.com/NixOS/nixpkgs/archive/nixos-unstable.tar.gz";
+  nixpkgs = fetchTarball "https://channels.nixos.org/nixos-unstable/nixexprs.tar.zst";
   pkgs = import nixpkgs { };
 in
 pkgs.callPackage ./package.nix { }
