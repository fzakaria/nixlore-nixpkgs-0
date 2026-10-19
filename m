From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/27] zizmor: install nushell completions
Date: Mon, 19 Oct 2026 09:58:52 +0000
Message-ID: <575942.patch.7f93769038f8@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/7f93769038f87d5f37463ff7d7bb93d1ecb825f2
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/zi/zizmor/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/zi/zizmor/package.nix b/pkgs/by-name/zi/zizmor/package.nix
index 99a76b909dc9..d7d2b1f78ca9 100644
--- a/pkgs/by-name/zi/zizmor/package.nix
+++ b/pkgs/by-name/zi/zizmor/package.nix
@@ -45,6 +45,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd zizmor \
       --bash <("$out/bin/zizmor" --completions bash) \
       --zsh <("$out/bin/zizmor" --completions zsh) \
+      --nushell <("$out/bin/zizmor" --completions nushell) \
       --fish <("$out/bin/zizmor" --completions fish)
   '';
 
