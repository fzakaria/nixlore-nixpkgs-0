From: "Tom Wieczorek" <tom@bibbu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffoci: fix program name for shell completion
Date: Tue, 16 Sep 2025 10:00:32 +0000
Message-ID: <443385.patch.0056dbea960e@nixpkgs.nixlore.dev>
In-Reply-To: <443385@nixpkgs.nixlore.dev>
References: <443385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443385/commits/0056dbea960e9df72b78116a93ef0ac3a5144ece
X-GitHub-Login: twz123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was a copy-and-paste error, obviously ... 🙈
---
 pkgs/by-name/di/diffoci/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/di/diffoci/package.nix b/pkgs/by-name/di/diffoci/package.nix
index c93faacefaf7..38427f28784e 100644
--- a/pkgs/by-name/di/diffoci/package.nix
+++ b/pkgs/by-name/di/diffoci/package.nix
@@ -37,7 +37,7 @@ buildGoModule rec {
           buildPackages.diffoci;
     in
     ''
-      installShellCompletion --cmd trivy \
+      installShellCompletion --cmd diffoci \
         --bash <(${diffoci}/bin/diffoci completion bash) \
         --fish <(${diffoci}/bin/diffoci completion fish) \
         --zsh <(${diffoci}/bin/diffoci completion zsh)
