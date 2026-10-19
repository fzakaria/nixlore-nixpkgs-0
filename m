From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/27] kdlfmt: install nushell completions
Date: Mon, 19 Oct 2026 09:58:36 +0000
Message-ID: <575942.patch.b854a7811d31@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/b854a7811d315038b75101115c0edf585ae32d09
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/kd/kdlfmt/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/kd/kdlfmt/package.nix b/pkgs/by-name/kd/kdlfmt/package.nix
index 56c309ea268a..a5a30738fe76 100644
--- a/pkgs/by-name/kd/kdlfmt/package.nix
+++ b/pkgs/by-name/kd/kdlfmt/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd kdlfmt \
       --bash <($out/bin/kdlfmt completions bash) \
       --fish <($out/bin/kdlfmt completions fish) \
+      --nushell <($out/bin/kdlfmt completions nushell) \
       --zsh <($out/bin/kdlfmt completions zsh)
   '';
 
