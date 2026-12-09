From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_26: 1.26.11 -> 1.26.12
Date: Wed, 09 Dec 2026 01:13:25 +0000
Message-ID: <599658.patch.636b276fe867@nixpkgs.nixlore.dev>
In-Reply-To: <599658@nixpkgs.nixlore.dev>
References: <599658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599658/commits/636b276fe867bd538c548cac5d203a61246a4fd9
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://go.dev/doc/devel/release#go1.26.minor
diff: https://github.com/golang/go/compare/go1.26.11...go1.26.12

Fixes: CVE-2026-97048, CVE-2026-97050, CVE-2026-97049, CVE-2026-97044,
CVE-2026-97047, CVE-2026-97053

(cherry picked from commit 14974a94c9caaa0253e1dee239942fafb689f904)
---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index ac65f1af9d1f..cfd20ee56cf2 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -8,10 +8,10 @@ let
   mkGoDerivation = callPackage ./generic.nix { };
 in
 mkGoDerivation (finalAttrs: {
-  version = "1.26.11";
+  version = "1.26.12";
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-1EEBsP8n7SpMda1GwXucdDWSCeLrLKfJ32y0/baOGWk=";
+    hash = "sha256-e6hJwtfQxIXHm+RGcKNpMQbmwWrbNz2NUPkvW9EAPAE=";
   };
   patches = [
     # This patch is never used in tree, and very rarely out-of-tree. The one exception is in
