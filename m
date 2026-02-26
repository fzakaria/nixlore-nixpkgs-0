From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] valkey: 8.1.4 -> 8.1.6
Date: Thu, 26 Feb 2026 01:26:48 +0000
Message-ID: <494208.patch.75ff9468eabc@nixpkgs.nixlore.dev>
In-Reply-To: <494208@nixpkgs.nixlore.dev>
References: <494208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494208/commits/75ff9468eabc826ffcaceab8f4ad6e1b530e30fc
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/valkey-io/valkey/releases/tag/8.1.6

Fixes: CVE-2026-21863, CVE-2026-67733
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index bfa1a3a01e25..c2c124ed31c7 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "8.1.4";
+  version = "8.1.6";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-obtmiDobMs/POqYH5XjqpzmjVrEC6gUsTc1rREDJ8tw=";
+    hash = "sha256-ZaWACLPcqTVYa8oKfdIFKUq/iqhmivE+4YE5zvUoT7I=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
