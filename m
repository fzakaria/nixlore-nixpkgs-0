From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] valkey: 9.1.3 -> 9.1.4
Date: Thu, 19 Nov 2026 19:07:39 +0000
Message-ID: <590559.patch.593f6805d42f@nixpkgs.nixlore.dev>
In-Reply-To: <590559@nixpkgs.nixlore.dev>
References: <590559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590559/commits/593f6805d42f0bbc181e6ca766f9f2b501e019ae
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/valkey-io/valkey/releases#release-9.1.4

diff: https://github.com/valkey-io/valkey/compare/9.1.3...9.1.4
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index c2a722da19ea..d04b90b3fec6 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.1.3";
+  version = "9.1.4";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-hRmxA/TV9P2OXMD515HlH5MFwQKZVVgNmmxyeDDXUJI=";
+    hash = "sha256-NAjiY5bhrYGUY76S9shjT3baaIbH8fTI/CLd9MWYxI8=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
