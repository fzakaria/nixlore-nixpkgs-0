From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/27] just: install nushell completions
Date: Mon, 19 Oct 2026 09:58:34 +0000
Message-ID: <575942.patch.16123829b1a8@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/16123829b1a89567ff853ec23239c6ae3a78230a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ju/just/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/just/package.nix b/pkgs/by-name/ju/just/package.nix
index ff918e2d3ef1..ed5de5b99a64 100644
--- a/pkgs/by-name/ju/just/package.nix
+++ b/pkgs/by-name/ju/just/package.nix
@@ -103,6 +103,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd just \
         --bash <($out/bin/just --completions bash) \
         --fish <($out/bin/just --completions fish) \
+        --nushell <($out/bin/just --completions nushell) \
         --zsh <($out/bin/just --completions zsh)
     '';
 
