From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/27] jwt-cli: install nushell completions
Date: Mon, 19 Oct 2026 09:58:35 +0000
Message-ID: <575942.patch.5369af111750@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/5369af111750d66cca5010f335536a35c41c8104
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/jw/jwt-cli/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/jw/jwt-cli/package.nix b/pkgs/by-name/jw/jwt-cli/package.nix
index 516af0f43fb1..b513aef2345e 100644
--- a/pkgs/by-name/jw/jwt-cli/package.nix
+++ b/pkgs/by-name/jw/jwt-cli/package.nix
@@ -26,6 +26,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd jwt \
       --bash <($out/bin/jwt completion bash) \
       --fish <($out/bin/jwt completion fish) \
+      --nushell <($out/bin/jwt completion nushell) \
       --zsh <($out/bin/jwt completion zsh)
   '';
 
