From: "jtrv" <46337843+jtrv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fish-lsp: install man page
Date: Tue, 06 Oct 2026 05:18:15 +0000
Message-ID: <570764.patch.3ffb6ec40e23@nixpkgs.nixlore.dev>
In-Reply-To: <570764@nixpkgs.nixlore.dev>
References: <570764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570764/commits/3ffb6ec40e23d7610a0c0c501e9f051a611213b1
X-GitHub-Login: jtrv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/fi/fish-lsp/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/fi/fish-lsp/package.nix b/pkgs/by-name/fi/fish-lsp/package.nix
index 6eb9cbde378c..61e4299dfe96 100644
--- a/pkgs/by-name/fi/fish-lsp/package.nix
+++ b/pkgs/by-name/fi/fish-lsp/package.nix
@@ -66,6 +66,8 @@ stdenv.mkDerivation (finalAttrs: {
         --fish <($out/bin/fish-lsp complete --fish)
     ''}
 
+    installManPage man/fish-lsp.1
+
     runHook postInstall
   '';
 
