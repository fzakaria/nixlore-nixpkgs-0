From: "Paolo Barbolini" <paolo.barbolini@m4ss.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hickory-dns: 0.26.3 -> 0.26.4
Date: Tue, 24 Nov 2026 17:08:33 +0000
Message-ID: <592648.patch.6e7bcf173dde@nixpkgs.nixlore.dev>
In-Reply-To: <592648@nixpkgs.nixlore.dev>
References: <592648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592648/commits/6e7bcf173dde569eca52e62893aa70079aee63d5
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 17eef6dd0dd2256b2b2a0fb03dddd923df26447c)
---
 pkgs/by-name/hi/hickory-dns/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hi/hickory-dns/package.nix b/pkgs/by-name/hi/hickory-dns/package.nix
index 14adc0a2e33a..e31f1b3f6c61 100644
--- a/pkgs/by-name/hi/hickory-dns/package.nix
+++ b/pkgs/by-name/hi/hickory-dns/package.nix
@@ -10,16 +10,16 @@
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
