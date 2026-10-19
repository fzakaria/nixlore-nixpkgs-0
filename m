From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/27] cocogitto: install nushell completions
Date: Mon, 19 Oct 2026 09:58:29 +0000
Message-ID: <575942.patch.eadd4c5e7562@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/eadd4c5e75623947bbe8e2877bf13c4bb3b2b9fb
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/co/cocogitto/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/co/cocogitto/package.nix b/pkgs/by-name/co/cocogitto/package.nix
index eb95536d5358..23b2a11c521a 100644
--- a/pkgs/by-name/co/cocogitto/package.nix
+++ b/pkgs/by-name/co/cocogitto/package.nix
@@ -42,6 +42,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd cog \
       --bash <($out/bin/cog generate-completions bash) \
       --fish <($out/bin/cog generate-completions fish) \
+      --nushell <($out/bin/cog generate-completions nu) \
       --zsh  <($out/bin/cog generate-completions zsh)
   '';
 
