From: "Mohammad Rafiq" <rafiq@rrv.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] git-bug: fix fish completions
Date: Tue, 09 Jun 2026 11:07:56 +0000
Message-ID: <529885.patch.b5e9cca16676@nixpkgs.nixlore.dev>
In-Reply-To: <529885@nixpkgs.nixlore.dev>
References: <529885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529885/commits/b5e9cca1667666e70abf6814c62dc0b1c759d7b1
X-GitHub-Login: rrvsh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gi/git-bug/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/gi/git-bug/package.nix b/pkgs/by-name/gi/git-bug/package.nix
index dc9051dc0c64..a426932eb317 100644
--- a/pkgs/by-name/gi/git-bug/package.nix
+++ b/pkgs/by-name/gi/git-bug/package.nix
@@ -53,6 +53,7 @@ buildGoModule (finalAttrs: {
 
   postInstall = ''
     installShellCompletion \
+      --cmd git-bug \
       --bash misc/completion/bash/git-bug \
       --zsh misc/completion/zsh/git-bug \
       --fish misc/completion/fish/git-bug
