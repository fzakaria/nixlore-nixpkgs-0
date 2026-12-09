From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_26: 1.26.11 -> 1.26.12
Date: Wed, 09 Dec 2026 01:32:46 +0000
Message-ID: <599661.patch.a893e76a2acd@nixpkgs.nixlore.dev>
In-Reply-To: <599661@nixpkgs.nixlore.dev>
References: <599661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599661/commits/a893e76a2acddbd4dce55ea64784e8ec5b1e3d44
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://go.dev/doc/devel/release#go1.26.minor
diff: https://github.com/golang/go/compare/go1.26.11...go1.26.12

Fixes: CVE-2026-97048, CVE-2026-97050, CVE-2026-97049, CVE-2026-97044,
CVE-2026-97047, CVE-2026-97053

Not-cherry-picked-because: compiler was extracted into generic.nix on unstable
---
 pkgs/development/compilers/go/1.26.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.26.nix b/pkgs/development/compilers/go/1.26.nix
index 64feb9fdf3f7..0fb23f59a9b2 100644
--- a/pkgs/development/compilers/go/1.26.nix
+++ b/pkgs/development/compilers/go/1.26.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.26.11";
+  version = "1.26.12";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-1EEBsP8n7SpMda1GwXucdDWSCeLrLKfJ32y0/baOGWk=";
+    hash = "sha256-e6hJwtfQxIXHm+RGcKNpMQbmwWrbNz2NUPkvW9EAPAE=";
   };
 
   strictDeps = true;
