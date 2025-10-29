From: "razahussain81238" <raza.hussain.81238@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] Remove python3 and util-linux from nativeBuildInputs (only needed at runtime)
Date: Wed, 29 Oct 2025 08:08:30 +0000
Message-ID: <456681.patch.32c13387eba4@nixpkgs.nixlore.dev>
In-Reply-To: <456681@nixpkgs.nixlore.dev>
References: <456681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/456681/commits/32c13387eba4d96da072545b87b013d8371073ab
X-GitHub-Login: razahussain81238
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/jj/jj-fzf/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/jj/jj-fzf/package.nix b/pkgs/by-name/jj/jj-fzf/package.nix
index eb2860bcff45..4f7b85816ff0 100644
--- a/pkgs/by-name/jj/jj-fzf/package.nix
+++ b/pkgs/by-name/jj/jj-fzf/package.nix
@@ -29,8 +29,6 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     makeWrapper
     pandoc
-    python3
-    util-linux
     installShellFiles
   ];
 
