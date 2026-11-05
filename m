From: "Arsenii Zorin" <me@wrb.bz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] typescript-language-server: update pnpmDeps hash for pnpm 12.18
Date: Thu, 05 Nov 2026 18:53:27 +0000
Message-ID: <583739.patch.44f53953fd52@nixpkgs.nixlore.dev>
In-Reply-To: <583739@nixpkgs.nixlore.dev>
References: <583739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583739/commits/44f53953fd52d6280df7979b3ec4e211a93ed869
X-GitHub-Login: wrbbz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pnpm 12.15.0 (pnpm/pnpm#17092) changed the store index format, so the
hash fetched with pnpm 12.9 no longer reproduces.

Verified on x86_64-linux and aarch64-darwin.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/ty/typescript-language-server/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typescript-language-server/package.nix b/pkgs/by-name/ty/typescript-language-server/package.nix
index 92d62946f2f9..38b4a51cf33a 100644
--- a/pkgs/by-name/ty/typescript-language-server/package.nix
+++ b/pkgs/by-name/ty/typescript-language-server/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation (finalAttrs: {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_12;
     fetcherVersion = 5;
-    hash = "sha256-klxImN6Bp5/t6V0LfsmYNBvSzYq9Qz9dIU2mkvScx5k=";
+    hash = "sha256-EYiQOBM7DmKKgtBZEBQSSgjLzCImjP1s7E7ep8q03cA=";
   };
 
   nativeBuildInputs = [
