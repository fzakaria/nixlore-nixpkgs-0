From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zsh-f-sy-h: 1.67 -> 1.67.1
Date: Sun, 30 Aug 2026 00:34:54 +0000
Message-ID: <557856.patch.0c5c92a5584c@nixpkgs.nixlore.dev>
In-Reply-To: <557856@nixpkgs.nixlore.dev>
References: <557856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557856/commits/0c5c92a5584c46cadf9074dbf3d02de5ec3ba870
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zs/zsh-f-sy-h/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/zs/zsh-f-sy-h/package.nix b/pkgs/by-name/zs/zsh-f-sy-h/package.nix
index 0277b290a2cb..ad3d7dca5bbb 100644
--- a/pkgs/by-name/zs/zsh-f-sy-h/package.nix
+++ b/pkgs/by-name/zs/zsh-f-sy-h/package.nix
@@ -6,13 +6,13 @@
 
 stdenvNoCC.mkDerivation rec {
   pname = "zsh-f-sy-h";
-  version = "1.67";
+  version = "1.67.1";
 
   src = fetchFromGitHub {
     owner = "z-shell";
     repo = "F-Sy-H";
     rev = "v${version}";
-    sha256 = "0bcsc4kgda577fs3bnvymmxdz3z5mf19pn8ngfqsklabnf79f5nf";
+    sha256 = "sha256-lB61hHEzGcmi25lNk33+NkvZr4e+TItzf86Sak5z/so=";
   };
 
   strictDeps = true;
