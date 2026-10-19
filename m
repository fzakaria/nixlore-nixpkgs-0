From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/27] pace: install nushell completions
Date: Mon, 19 Oct 2026 09:58:41 +0000
Message-ID: <575942.patch.6f7933775d18@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/6f7933775d1878312fd4b29261218c3bc4e080e0
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/pa/pace/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/pa/pace/package.nix b/pkgs/by-name/pa/pace/package.nix
index d2289e9998dd..99864e2c47bb 100644
--- a/pkgs/by-name/pa/pace/package.nix
+++ b/pkgs/by-name/pa/pace/package.nix
@@ -27,6 +27,7 @@ rustPlatform.buildRustPackage {
     installShellCompletion --cmd pace \
       --bash <($out/bin/pace setup completions bash) \
       --fish <($out/bin/pace setup completions fish) \
+      --nushell <($out/bin/pace setup completions nushell) \
       --zsh <($out/bin/pace setup completions zsh)
   '';
 
