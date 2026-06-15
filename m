From: "nikhilmaddirala" <nikhil.maddirala@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] openclaw: 2026.6.5 -> 2026.6.6
Date: Mon, 15 Jun 2026 21:50:32 +0000
Message-ID: <532096.patch.354819d060fe@nixpkgs.nixlore.dev>
In-Reply-To: <532096@nixpkgs.nixlore.dev>
References: <532096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532096/commits/354819d060fe9cfb9661ff754173db511d216df3
X-GitHub-Login: nikhilmaddirala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/openclaw/openclaw/releases/tag/v2026.6.6
---
 pkgs/by-name/op/openclaw/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/op/openclaw/package.nix b/pkgs/by-name/op/openclaw/package.nix
index 2daf7fb4c817..f0a5838d9d54 100644
--- a/pkgs/by-name/op/openclaw/package.nix
+++ b/pkgs/by-name/op/openclaw/package.nix
@@ -11,7 +11,7 @@
   versionCheckHook,
   rolldown,
   installShellFiles,
-  version ? "2026.6.5",
+  version ? "2026.6.6",
 }:
 let
   pnpm = pnpm_11.override { nodejs-slim = nodejs-slim_22; };
@@ -24,10 +24,10 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "openclaw";
     repo = "openclaw";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hiYbIhE13XMFIeB0zmb6AHlfw8le6vpJgCqN81YWGsE=";
+    hash = "sha256-sgLyNHQNnuEWZBaIxqJUz9o0x+P1EgNuLlUfy1iRunk=";
   };
 
-  pnpmDepsHash = "sha256-7RQJAVWqhauG8JrF8AD1VU1IJRM+SH05aHAfmFaXraU=";
+  pnpmDepsHash = "sha256-D8ujY5Y7ix3/j6Z8ZMAIXnemQ0hDNkheBLsNMMCxBHQ=";
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
