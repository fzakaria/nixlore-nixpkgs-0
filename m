From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: 0.26.3 -> 0.26.4
Date: Tue, 24 Nov 2026 15:55:14 +0000
Message-ID: <592631.patch.17eef6dd0dd2@nixpkgs.nixlore.dev>
In-Reply-To: <592631@nixpkgs.nixlore.dev>
References: <592631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592631/commits/17eef6dd0dd2256b2b2a0fb03dddd923df26447c
X-GitHub-Login: paolobarbolini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hickory-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 85d8fd363e23..5ebf750e7d75 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -11,16 +11,16 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hickory-dns";
-  version = "0.26.3";
+  version = "0.26.4";
 
   src = fetchFromGitHub {
     owner = "hickory-dns";
     repo = "hickory-dns";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zm8qMYqdDEZjtNC9arMzCAxPpBRRRwiHsb3lsP/cHIg=";
+    hash = "sha256-h36lTanT8hBw3dDH5v5QvQrcreD9t/r6NxAxEvWlhFo=";
   };
 
-  cargoHash = "sha256-u6Uf9lhrFgWfzIXZ3DIPk2JdDTdd1qBTkqUgmSspR9c=";
+  cargoHash = "sha256-dsU3wuONqGhMG4tyb3GRO5Kinu95OqiiRJjP+tYwRfg=";
 
   buildFeatures = [
     "blocklist"
