From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/27] zmx: install nushell completions
Date: Mon, 19 Oct 2026 09:58:53 +0000
Message-ID: <575942.patch.406ff9563951@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/406ff9563951d320e27ba96f209167e4c956a131
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/zm/zmx/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zm/zmx/package.nix b/pkgs/by-name/zm/zmx/package.nix
index 78b797afe956..c97aafa6e2a6 100644
--- a/pkgs/by-name/zm/zmx/package.nix
+++ b/pkgs/by-name/zm/zmx/package.nix
@@ -91,6 +91,7 @@ stdenv.mkDerivation (finalAttrs: {
     installShellCompletion --cmd ${finalAttrs.meta.mainProgram} \
       --bash <($out/bin/zmx completions bash) \
       --zsh <($out/bin/zmx completions zsh) \
+      --nushell <($out/bin/zmx completions nu) \
       --fish <($out/bin/zmx completions fish)
   '';
 
