From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] go_1_27: 1.27.4 -> 1.27.5
Date: Wed, 09 Dec 2026 01:28:11 +0000
Message-ID: <599660.patch.c25725ae846c@nixpkgs.nixlore.dev>
In-Reply-To: <599660@nixpkgs.nixlore.dev>
References: <599660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599660/commits/c25725ae846c9175eb9793e795db95ecf19f6503
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://go.dev/doc/devel/release#go1.27.minor
diff: https://github.com/golang/go/compare/go1.27.4...go1.27.5

Fixes: CVE-2026-97048, CVE-2026-97050, CVE-2026-97049, CVE-2026-97044,
CVE-2026-97047, CVE-2026-97053

Not-cherry-picked-because: compiler was extracted into generic.nix on unstable
---
 pkgs/development/compilers/go/1.27.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/go/1.27.nix b/pkgs/development/compilers/go/1.27.nix
index 785da5bce8fa..607ab24a2f3c 100644
--- a/pkgs/development/compilers/go/1.27.nix
+++ b/pkgs/development/compilers/go/1.27.nix
@@ -25,11 +25,11 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "go";
-  version = "1.27.4";
+  version = "1.27.5";
 
   src = fetchurl {
     url = "https://go.dev/dl/go${finalAttrs.version}.src.tar.gz";
-    hash = "sha256-c8+4VxrsDAEXdofbhxY9Rqog6XeWcncokaoXZU2aYJk=";
+    hash = "sha256-cri6xmlmaxpycG8HA7q/iTbzFhg6/UzcR5rbKlmzR3k=";
   };
 
   strictDeps = true;
