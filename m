From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 068/100] s2n-tls: 1.7.12 -> 1.7.14
Date: Fri, 04 Dec 2026 11:44:57 +0000
Message-ID: <597473.patch.c142521389c3@nixpkgs.nixlore.dev>
In-Reply-To: <597473@nixpkgs.nixlore.dev>
References: <597473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597473/commits/c142521389c366dbbfe6da4a69b426ce20d4fcd7
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261204114457.b4131ME38E-QKa9cxW-jtYLge8mWjAfFnBBs0f5zt18@z>

(cherry picked from commit 1ebb9d64f19c8ff169f2c29ff4bd34a1d89ddd7d)
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 201c70440d84..4a36940a7f59 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "s2n-tls";
-  version = "1.7.12";
+  version = "1.7.14";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2DbRhS4TQCK8ttFLVlIL9QYa1LHMJSoZWF9q7qVqGaY=";
+    hash = "sha256-GkRkhfOZsUn35A7S0EExxNcsVN5nudhdgKuEhfJto+w=";
   };
 
   outputs = [
