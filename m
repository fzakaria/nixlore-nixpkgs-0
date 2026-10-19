From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/27] go-task: install nushell completions
Date: Mon, 19 Oct 2026 09:58:33 +0000
Message-ID: <575942.patch.566b7b5c261f@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/566b7b5c261f9fb8ae26926d400856f456a76c04
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/go/go-task/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/go/go-task/package.nix b/pkgs/by-name/go/go-task/package.nix
index e52f5b2f2a5c..df900b139125 100644
--- a/pkgs/by-name/go/go-task/package.nix
+++ b/pkgs/by-name/go/go-task/package.nix
@@ -40,6 +40,7 @@ buildGoModule (finalAttrs: {
     installShellCompletion --cmd task \
       --bash <($out/bin/task --completion bash) \
       --fish <($out/bin/task --completion fish) \
+      --nushell <($out/bin/task --completion nushell) \
       --zsh <($out/bin/task --completion zsh)
   '';
 
