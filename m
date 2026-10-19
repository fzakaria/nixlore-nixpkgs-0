From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/27] espup: install nushell completions
Date: Mon, 19 Oct 2026 09:58:31 +0000
Message-ID: <575942.patch.19f46dd52dee@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/19f46dd52dee3123f2034b3fb067fa996417a488
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/es/espup/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/es/espup/package.nix b/pkgs/by-name/es/espup/package.nix
index 678ab0d6a0a8..164fb310e181 100644
--- a/pkgs/by-name/es/espup/package.nix
+++ b/pkgs/by-name/es/espup/package.nix
@@ -57,6 +57,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd espup \
       --bash <($out/bin/espup completions bash) \
       --fish <($out/bin/espup completions fish) \
+      --nushell <($out/bin/espup completions nushell) \
       --zsh <($out/bin/espup completions zsh)
   '';
 
