From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/31] nixos-rebuild-ng: add fish shell completions
Date: Mon, 03 Aug 2026 11:58:40 +0000
Message-ID: <548796.patch.29b1413af9f8@nixpkgs.nixlore.dev>
In-Reply-To: <548796@nixpkgs.nixlore.dev>
References: <548796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548796/commits/29b1413af9f814839f89f19cbe623ec7024f15de
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/nixos-rebuild-ng/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
index 8112f3d867f8..6abad34892bb 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/package.nix
@@ -55,6 +55,7 @@ python3Packages.buildPythonApplication rec {
 
     installShellCompletion --cmd ${executable} \
       --bash <(shtab --shell bash nixos_rebuild.get_main_parser) \
+      --fish <(shtab --shell fish nixos_rebuild.get_main_parser) \
       --zsh <(shtab --shell zsh nixos_rebuild.get_main_parser)
   '';
 
