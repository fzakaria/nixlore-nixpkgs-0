From: "MK" <fengmk2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] vite-plus: skip network-dependent version resolution test
Date: Sun, 21 Jun 2026 13:50:04 +0000
Message-ID: <533925.patch.42f983c0b54e@nixpkgs.nixlore.dev>
In-Reply-To: <533925@nixpkgs.nixlore.dev>
References: <533925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533925/commits/42f983c0b54ed22e00712e9c7945e75c4d27fa96
X-GitHub-Login: fengmk2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Codex (GPT-6)
---
 pkgs/by-name/vi/vite-plus/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/vi/vite-plus/package.nix b/pkgs/by-name/vi/vite-plus/package.nix
index 5b6fefb3cc26..ed886a608483 100644
--- a/pkgs/by-name/vi/vite-plus/package.nix
+++ b/pkgs/by-name/vi/vite-plus/package.nix
@@ -214,6 +214,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=commands::env::config::tests::"
     "--skip=commands::env::exec::tests::"
     "--skip=commands::env::pin::tests::"
+    "--skip=shim::dispatch::tests::test_resolve_with_cache_resolves_partial_env_version"
     # Rendering test sensitive to environment
     "--skip=help::tests::render_help_doc_appends_documentation_footer"
   ];
