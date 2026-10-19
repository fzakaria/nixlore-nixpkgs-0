From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/27] uv: install nushell completions
Date: Mon, 19 Oct 2026 09:58:50 +0000
Message-ID: <575942.patch.afc61e1cc180@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/afc61e1cc180f6e848a9edb1089c0072f89bfa02
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/uv/uv/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 70069590e56c..a4aca4cd6172 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -63,6 +63,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
         installShellCompletion --cmd uv \
           --bash <(${emulator} $out/bin/uv generate-shell-completion bash) \
           --fish <(${emulator} $out/bin/uv generate-shell-completion fish) \
+          --nushell <(${emulator} $out/bin/uv generate-shell-completion nushell) \
           --zsh <(${emulator} $out/bin/uv generate-shell-completion zsh)
       ''
     )
