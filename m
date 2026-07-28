From: "dfjay" <mail@dfjay.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] svelte-check: add dfjay as maintainer
Date: Tue, 28 Jul 2026 18:25:42 +0000
Message-ID: <546779.patch.1234de70dec2@nixpkgs.nixlore.dev>
In-Reply-To: <546779@nixpkgs.nixlore.dev>
References: <546779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546779/commits/1234de70dec29ebe64e06d3ccc89162fddfe500d
X-GitHub-Login: dfjay
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/sv/svelte-check/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index c2db29dcf953..c6de41e048da 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -82,6 +82,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/sveltejs/language-tools";
     license = lib.licenses.mit;
     mainProgram = "svelte-check";
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ dfjay ];
   };
 })
