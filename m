From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/27] asdf-vm: install nushell completions
Date: Mon, 19 Oct 2026 09:58:27 +0000
Message-ID: <575942.patch.78e904cb5b02@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/78e904cb5b020ceeb76f3ebeaba79d02d5d6bca0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/as/asdf-vm/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/as/asdf-vm/package.nix b/pkgs/by-name/as/asdf-vm/package.nix
index 0bc5ae37c5c2..1dd2e1949a02 100644
--- a/pkgs/by-name/as/asdf-vm/package.nix
+++ b/pkgs/by-name/as/asdf-vm/package.nix
@@ -46,6 +46,7 @@ buildGoModule (finalAttrs: {
     installShellCompletion --cmd asdf \
       --bash <($out/bin/asdf completion bash) \
       --fish <($out/bin/asdf completion fish) \
+      --nushell <($out/bin/asdf completion nushell) \
       --zsh <($out/bin/asdf completion zsh)
   '';
 
