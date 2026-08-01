From: "Vinicius Deolindo" <git@vini.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] jujutsu: add `nushell` completions
Date: Sat, 01 Aug 2026 09:54:34 +0000
Message-ID: <548028.patch.3346af0fa508@nixpkgs.nixlore.dev>
In-Reply-To: <548028@nixpkgs.nixlore.dev>
References: <548028@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548028/commits/3346af0fa5088b4acac6d097c2f3d07e43bd99ff
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9b344f1e9488e3f5c0d5f535c0a1e84009df4422)
---
 pkgs/by-name/ju/jujutsu/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ju/jujutsu/package.nix b/pkgs/by-name/ju/jujutsu/package.nix
index 7cb5571eb585..5f9ff24f6735 100644
--- a/pkgs/by-name/ju/jujutsu/package.nix
+++ b/pkgs/by-name/ju/jujutsu/package.nix
@@ -69,6 +69,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       installShellCompletion --cmd jj \
         --bash <(COMPLETE=bash ${jj}) \
         --fish <(COMPLETE=fish ${jj}) \
+        --nushell <(${jj} util completion nushell) \
         --zsh <(COMPLETE=zsh ${jj})
     '';
 
