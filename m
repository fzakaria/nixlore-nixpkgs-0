From: =?utf-8?q?Emilio_L=C3=B3pez?= <emilio.lopez@trailofbits.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] btor2tools: 0-unstable-2024-08-07 -> 0-unstable-2025-09-18
Date: Wed, 24 Sep 2025 01:18:10 +0000
Message-ID: <445678.patch.2b45b9bde420@nixpkgs.nixlore.dev>
In-Reply-To: <445678@nixpkgs.nixlore.dev>
References: <445678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445678/commits/2b45b9bde420a1a73e7dba9fe0a8b995861e4ad0
X-GitHub-Login: elopez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes build failure with cmake 4
---
 pkgs/by-name/bt/btor2tools/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/bt/btor2tools/package.nix b/pkgs/by-name/bt/btor2tools/package.nix
index e47800f7aa2c..50591eba7f09 100644
--- a/pkgs/by-name/bt/btor2tools/package.nix
+++ b/pkgs/by-name/bt/btor2tools/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation {
   pname = "btor2tools";
-  version = "0-unstable-2024-08-07";
+  version = "0-unstable-2025-09-18";
 
   src = fetchFromGitHub {
     owner = "boolector";
     repo = "btor2tools";
-    rev = "44bcadbfede292ff4c4a4a8962cc18130de522fb";
-    sha256 = "0ncl4xwms8d656x95ga8v8zjybx4cmdl5hlcml7dpcgm3p8qj4ks";
+    rev = "d33c73ff1d173f1bfac8ba6b1c6d68ba62c55f8e";
+    sha256 = "sha256-RVjZ5HM2yQ3eAICFuzwvNeQDXzWzzSiCCslIWMJi6U8=";
   };
 
   nativeBuildInputs = [ cmake ] ++ lib.optional stdenv.hostPlatform.isDarwin fixDarwinDylibNames;
