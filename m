From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/27] rattler-build: install nushell completions
Date: Mon, 19 Oct 2026 09:58:44 +0000
Message-ID: <575942.patch.956228547a76@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/956228547a76a76b574f283836b1d9b2749cb8b9
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ra/rattler-build/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ra/rattler-build/package.nix b/pkgs/by-name/ra/rattler-build/package.nix
index fae3030271a6..c92986eccb09 100644
--- a/pkgs/by-name/ra/rattler-build/package.nix
+++ b/pkgs/by-name/ra/rattler-build/package.nix
@@ -52,6 +52,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd rattler-build \
         --bash <(${emulator} $out/bin/rattler-build completion --shell bash) \
         --fish <(${emulator} $out/bin/rattler-build completion --shell fish) \
+        --nushell <(${emulator} $out/bin/rattler-build completion --shell nushell) \
         --zsh <(${emulator} $out/bin/rattler-build completion --shell zsh)
     ''
   );
