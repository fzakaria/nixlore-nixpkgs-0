From: "SandaruKasa" <sandarukasa@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delta: un-swap fish & zsh completions
Date: Sun, 05 Jul 2026 23:13:49 +0000
Message-ID: <538816.patch.d48e9c041d4c@nixpkgs.nixlore.dev>
In-Reply-To: <538816@nixpkgs.nixlore.dev>
References: <538816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538816/commits/d48e9c041d4cae484a39c6d871d992769e7c5c58
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/delta/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/de/delta/package.nix b/pkgs/by-name/de/delta/package.nix
index 44182f77bff7..3506927618c3 100644
--- a/pkgs/by-name/de/delta/package.nix
+++ b/pkgs/by-name/de/delta/package.nix
@@ -45,8 +45,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     installShellCompletion --cmd delta \
       --bash <($out/bin/delta --generate-completion bash) \
-      --fish <($out/bin/delta --generate-completion zsh) \
-      --zsh <($out/bin/delta --generate-completion fish)
+      --fish <($out/bin/delta --generate-completion fish) \
+      --zsh <($out/bin/delta --generate-completion zsh)
   '';
 
   # test_env_parsing_with_pager_set_to_bat sets environment variables,
