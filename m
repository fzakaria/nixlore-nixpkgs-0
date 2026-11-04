From: "Willow Carlson-Huber" <willow.carlsonhuber@canonical.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] caper: 0.9 -> 1.0
Date: Wed, 04 Nov 2026 22:59:32 +0000
Message-ID: <583366.patch.f782d6384311@nixpkgs.nixlore.dev>
In-Reply-To: <583366@nixpkgs.nixlore.dev>
References: <583366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583366/commits/f782d63843116ad1511c1edb3399604fc699c76d
X-GitHub-Login: allegedengineer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.com/niksu/caper/-/blob/master/CHANGELOG?ref_type=heads#L69
---
 pkgs/by-name/ca/caper/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ca/caper/package.nix b/pkgs/by-name/ca/caper/package.nix
index 56900ec36b8b..23d632b2f84e 100644
--- a/pkgs/by-name/ca/caper/package.nix
+++ b/pkgs/by-name/ca/caper/package.nix
@@ -8,13 +8,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "caper";
-  version = "0.9";
+  version = "1.0";
 
   src = fetchFromGitLab {
     owner = "niksu";
     repo = "caper";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-TSryjz0NrGdkc+6vmfBqsuVpV3N9FvteTFsVqpUcm0w=";
+    hash = "sha256-Ih7PSzPDZ7p+T/1SWE7xSS30uaGtL6kX64/doFAfhtQ=";
   };
 
   nativeBuildInputs = [
