From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/27] forgejo-cli: install nushell completions
Date: Mon, 19 Oct 2026 09:58:32 +0000
Message-ID: <575942.patch.a0f0b6622984@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/a0f0b6622984c3bdbbe31dc34086ae03d0c9133b
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/fo/forgejo-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/fo/forgejo-cli/package.nix b/pkgs/by-name/fo/forgejo-cli/package.nix
index b19346a413d3..bfab76b3136f 100644
--- a/pkgs/by-name/fo/forgejo-cli/package.nix
+++ b/pkgs/by-name/fo/forgejo-cli/package.nix
@@ -54,6 +54,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd fj \
       --bash <($out/bin/fj completion bash | grep -v '^Could not find keys file. Creating a new file.$') \
       --fish <($out/bin/fj completion fish | grep -v '^Could not find keys file. Creating a new file.$') \
+      --nushell <($out/bin/fj completion nushell | grep -v '^Could not find keys file. Creating a new file.$') \
       --zsh  <($out/bin/fj completion zsh  | grep -v '^Could not find keys file. Creating a new file.$')
   '';
 
