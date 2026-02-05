From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] n8n: 1.123.11 -> 1.123.17
Date: Thu, 05 Feb 2026 18:28:54 +0000
Message-ID: <487375.patch.69cc16b46fc1@nixpkgs.nixlore.dev>
In-Reply-To: <487375@nixpkgs.nixlore.dev>
References: <487375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/487375/commits/69cc16b46fc1f458c5e197b6c4e349c8bb9c05d5
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes https://github.com/NixOS/nixpkgs/issues/487298 (CVE-2026-25055)
Fixes https://github.com/NixOS/nixpkgs/issues/487568 (CVE-2026-1470)

Releases:
- https://github.com/n8n-io/n8n/releases/tag/n8n%401.123.12
- https://github.com/n8n-io/n8n/releases/tag/n8n%401.123.17

Not-cherry-picked-because: unstable has advanced to the next major version
---
 pkgs/by-name/n8/n8n/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/n8/n8n/package.nix b/pkgs/by-name/n8/n8n/package.nix
index f63e7ff19846..5757949ca270 100644
--- a/pkgs/by-name/n8/n8n/package.nix
+++ b/pkgs/by-name/n8/n8n/package.nix
@@ -18,20 +18,20 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "n8n";
-  version = "1.123.11";
+  version = "1.123.17";
 
   src = fetchFromGitHub {
     owner = "n8n-io";
     repo = "n8n";
     tag = "n8n@${finalAttrs.version}";
-    hash = "sha256-TedAyQSSqZABBrgtFbNyG/bPZo4x44CpR5mRxBMpSyc=";
+    hash = "sha256-VNVW15TQ6QSSDYgINpCoWDlqMAN0ia/ozs9fUorAZLs=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 3;
-    hash = "sha256-B/Kxih6hG5dtyPR197knRPqPQhj7cf9mwu8X/JGJ8xc=";
+    hash = "sha256-ukkNabsi6Fmnxh+/2/qLjkdV8Y21JQ+lxWnnTssAIA0=";
   };
 
   nativeBuildInputs = [
