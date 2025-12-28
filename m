From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wolfssl: 5.8.2 -> 5.8.4
Date: Sun, 28 Dec 2025 03:07:54 +0000
Message-ID: <474708.patch.bd688bfbcdc0@nixpkgs.nixlore.dev>
In-Reply-To: <474708@nixpkgs.nixlore.dev>
References: <474708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474708/commits/bd688bfbcdc0439824d9fb255cacf811260b5eb0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes CVE-2025-12888, CVE-2025-11936, CVE-2025-11935, CVE-2025-11934,
CVE-2025-11933, CVE-2025-11931, CVE-2025-11932 and CVE-2025-12889.

Fixes #470470
Fixes #470471

Changes:
https://github.com/wolfSSL/wolfssl/releases/tag/v5.8.4-stable
(cherry picked from commit b4bdc1b3773e487a577b57b4daaf91157fa47026)
---
 pkgs/by-name/wo/wolfssl/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/wo/wolfssl/package.nix b/pkgs/by-name/wo/wolfssl/package.nix
index b85e2c2016e0..e904c4dfefcc 100644
--- a/pkgs/by-name/wo/wolfssl/package.nix
+++ b/pkgs/by-name/wo/wolfssl/package.nix
@@ -17,13 +17,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "wolfssl-${variant}";
-  version = "5.8.2";
+  version = "5.8.4";
 
   src = fetchFromGitHub {
     owner = "wolfSSL";
     repo = "wolfssl";
     tag = "v${finalAttrs.version}-stable";
-    hash = "sha256-rWBfpI6tdpKvQA/XdazBvU5hzyai5PtKRBpM4iplZDU=";
+    hash = "sha256-vfJKmDdM0r591t5GnuSS7NyiUYXCQOTKbWLVydB3N9s=";
   };
 
   postPatch = ''
