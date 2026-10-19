From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/27] omnix: install nushell completions
Date: Mon, 19 Oct 2026 09:58:40 +0000
Message-ID: <575942.patch.33a21a28bd47@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/33a21a28bd478bc8eee511ed08ee8b7e766533f4
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/om/omnix/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/om/omnix/package.nix b/pkgs/by-name/om/omnix/package.nix
index 47a5972a4c3e..7aee44e3bce8 100644
--- a/pkgs/by-name/om/omnix/package.nix
+++ b/pkgs/by-name/om/omnix/package.nix
@@ -109,6 +109,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd om \
       --bash <($out/bin/om completion bash) \
       --fish <($out/bin/om completion fish) \
+      --nushell <($out/bin/om completion nushell) \
       --zsh <($out/bin/om completion zsh)
   '';
 
