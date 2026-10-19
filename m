From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/27] ruff: install nushell completions
Date: Mon, 19 Oct 2026 09:58:46 +0000
Message-ID: <575942.patch.001eb3eabe16@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/001eb3eabe166c3baa95f63da93956b129650d01
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ru/ruff/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ru/ruff/package.nix b/pkgs/by-name/ru/ruff/package.nix
index 069b5c7c62fa..b7c69e1799f6 100644
--- a/pkgs/by-name/ru/ruff/package.nix
+++ b/pkgs/by-name/ru/ruff/package.nix
@@ -51,6 +51,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd ruff \
         --bash <(${emulator} $out/bin/ruff generate-shell-completion bash) \
         --fish <(${emulator} $out/bin/ruff generate-shell-completion fish) \
+        --nushell <(${emulator} $out/bin/ruff generate-shell-completion nushell) \
         --zsh <(${emulator} $out/bin/ruff generate-shell-completion zsh)
     ''
   );
