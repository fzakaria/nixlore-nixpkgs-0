From: "Anish Pallati" <i@anish.land>
To: nixpkgs@nixlore.dev
Subject: [PATCH 19/27] rip2: install nushell completions
Date: Mon, 19 Oct 2026 09:58:45 +0000
Message-ID: <575942.patch.3b65fad6d637@nixpkgs.nixlore.dev>
In-Reply-To: <575942@nixpkgs.nixlore.dev>
References: <575942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575942/commits/3b65fad6d63711f6029da61463289257f772415a
X-GitHub-Login: ap-1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Anish Pallati <i@anish.land>
---
 pkgs/by-name/ri/rip2/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/ri/rip2/package.nix b/pkgs/by-name/ri/rip2/package.nix
index b4f92dab2626..2913f3b8b53d 100644
--- a/pkgs/by-name/ri/rip2/package.nix
+++ b/pkgs/by-name/ri/rip2/package.nix
@@ -34,6 +34,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     installShellCompletion --cmd rip \
       --bash <($out/bin/rip completions bash) \
       --fish <($out/bin/rip completions fish) \
+      --nushell <($out/bin/rip completions nushell) \
       --zsh <($out/bin/rip completions zsh)
   '';
 
