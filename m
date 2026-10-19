From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/27] koji: install nushell completions
Date: Mon, 19 Oct 2026 09:58:37 +0000
Message-ID: <575942.patch.7ac718e5ba86@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/7ac718e5ba864047abc87ef09944327bec655042
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ko/koji/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ko/koji/package.nix b/pkgs/by-name/ko/koji/package.nix
index c6c8fb15fc8e..08025b37c4de 100644
--- a/pkgs/by-name/ko/koji/package.nix
+++ b/pkgs/by-name/ko/koji/package.nix
@@ -55,6 +55,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd koji \
       --bash <($out/bin/koji completions bash) \
       --fish <($out/bin/koji completions fish) \
+      --nushell <($out/bin/koji completions nushell) \
       --zsh <($out/bin/koji completions zsh)
   '';
 
