From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] [release-25.11] valkey: 8.1.6 -> 8.1.7
Date: Thu, 07 May 2026 03:08:19 +0000
Message-ID: <517516.patch.a583374c770f@nixpkgs.nixlore.dev>
In-Reply-To: <517516@nixpkgs.nixlore.dev>
References: <517516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517516/commits/a583374c770f44c8968451cd8a2f88be8a93e06d
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/valkey-io/valkey/compare/8.1.6...8.1.7
* changelog: https://github.com/valkey-io/valkey/releases/tag/8.1.7

Resolves CVE-2026-23479 CVE-2026-25243 CVE-2026-23631

Not-cherry-picked-because: unstable has 9.0.x
---
 pkgs/by-name/va/valkey/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/va/valkey/package.nix b/pkgs/by-name/va/valkey/package.nix
index c2c124ed31c7..b2fbb78c7eef 100644
--- a/pkgs/by-name/va/valkey/package.nix
+++ b/pkgs/by-name/va/valkey/package.nix
@@ -25,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "valkey";
-  version = "8.1.6";
+  version = "8.1.7";
 
   src = fetchFromGitHub {
     owner = "valkey-io";
     repo = "valkey";
     rev = finalAttrs.version;
-    hash = "sha256-ZaWACLPcqTVYa8oKfdIFKUq/iqhmivE+4YE5zvUoT7I=";
+    hash = "sha256-3vMO3cSQK+44AT0bw67QOgwfTIoU/9f/FhNXzD99z3M=";
   };
 
   patches = lib.optional useSystemJemalloc ./use_system_jemalloc.patch;
