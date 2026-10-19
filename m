From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/27] moon: install nushell completions
Date: Mon, 19 Oct 2026 09:58:39 +0000
Message-ID: <575942.patch.9fb25148b8d1@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/9fb25148b8d1f23117df7a6c2eb232576d3f60dd
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/mo/moon/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/mo/moon/package.nix b/pkgs/by-name/mo/moon/package.nix
index f21aaae0651d..0bddeb1ce370 100644
--- a/pkgs/by-name/mo/moon/package.nix
+++ b/pkgs/by-name/mo/moon/package.nix
@@ -53,6 +53,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd moon \
         --bash <(${emulator} $out/bin/moon completions --shell bash) \
         --fish <(${emulator} $out/bin/moon completions --shell fish) \
+        --nushell <(${emulator} $out/bin/moon completions --shell nushell) \
         --zsh <(${emulator} $out/bin/moon completions --shell zsh)
     ''
   );
