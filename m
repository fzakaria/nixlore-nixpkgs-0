From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: 9.1.4 -> 9.1.5
Date: Wed, 09 Dec 2026 22:09:21 +0000
Message-ID: <600050.patch.e538d8d7bbb4@nixpkgs.nixlore.dev>
In-Reply-To: <600050@nixpkgs.nixlore.dev>
References: <600050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600050/commits/e538d8d7bbb4583f803b8766951e0a3d05382f42
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/valkey-io/valkey/releases/tag/9.1.5

diff: https://github.com/valkey-io/valkey/compare/9.1.4...9.1.5
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index d04b90b3fec6..a3512633821b 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -24,13 +24,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "9.1.4";
+  version = "9.1.5";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-NAjiY5bhrYGUY76S9shjT3baaIbH8fTI/CLd9MWYxI8=";
+    hash = "sha256-M/OZSdyRKIZqaFOyFv5e+BzHQXQa+Lo0NR0oz7Juggc=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
