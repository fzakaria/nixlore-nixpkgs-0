From: "Ye Thatoe Kyaw" <thatoe@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pnpm: add missing pn/pnx bin aliases
Date: Tue, 08 Sep 2026 17:36:18 +0000
Message-ID: <561340.patch.33f935f97e1a@nixpkgs.nixlore.dev>
In-Reply-To: <561340@nixpkgs.nixlore.dev>
References: <561340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561340/commits/33f935f97e1a5f85586f63cc2d66b96679f6f19b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit ca61424710017ab04b0fcc828bb88884e501f3b6)
---
 pkgs/development/tools/pnpm/generic.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/tools/pnpm/generic.nix b/pkgs/development/tools/pnpm/generic.nix
index 9de5e0ab6bef..5958e8787fe0 100644
--- a/pkgs/development/tools/pnpm/generic.nix
+++ b/pkgs/development/tools/pnpm/generic.nix
@@ -65,6 +65,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       cp -R . $out/libexec/pnpm
       ln -s $out/libexec/pnpm/bin/pnpm.${ext} $out/bin/pnpm
       ln -s $out/libexec/pnpm/bin/pnpx.${ext} $out/bin/pnpx
+      ln -s pnpm $out/bin/pn
+      ln -s pnpx $out/bin/pnx
 
       runHook postInstall
     '';
