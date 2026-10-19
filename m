From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/27] qrtool: install nushell completions
Date: Mon, 19 Oct 2026 09:58:43 +0000
Message-ID: <575942.patch.de1867433acd@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/de1867433acd55eddf1fd7c3dca53329e8aa5863
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/qr/qrtool/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/qr/qrtool/package.nix b/pkgs/by-name/qr/qrtool/package.nix
index 0e5a4a6c19b6..2873d7ee9a3c 100644
--- a/pkgs/by-name/qr/qrtool/package.nix
+++ b/pkgs/by-name/qr/qrtool/package.nix
@@ -33,6 +33,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd qrtool \
       --bash <($out/bin/qrtool completion bash) \
       --fish <($out/bin/qrtool completion fish) \
+      --nushell <($out/bin/qrtool completion nushell) \
       --zsh <($out/bin/qrtool completion zsh)
   '';
 
