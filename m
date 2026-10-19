From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/27] atuin: install nushell completions
Date: Mon, 19 Oct 2026 09:58:28 +0000
Message-ID: <575942.patch.76ca0f4a3d7e@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/76ca0f4a3d7ef45b649cf0b75e6a6910c438e5a3
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/at/atuin/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/at/atuin/package.nix b/pkgs/by-name/at/atuin/package.nix
index 7439fb334c34..eb98299affb6 100644
--- a/pkgs/by-name/at/atuin/package.nix
+++ b/pkgs/by-name/at/atuin/package.nix
@@ -79,6 +79,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd atuin \
       --bash <($out/bin/atuin gen-completions -s bash) \
       --fish <($out/bin/atuin gen-completions -s fish) \
+      --nushell <($out/bin/atuin gen-completions -s nushell) \
       --zsh <($out/bin/atuin gen-completions -s zsh)
   '';
 
