From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] swig: 4.4.1 -> 4.5.1
Date: Wed, 19 Aug 2026 18:47:38 +0000
Message-ID: <554403.patch.bfb7f2395246@nixpkgs.nixlore.dev>
In-Reply-To: <554403@nixpkgs.nixlore.dev>
References: <554403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554403/commits/bfb7f2395246269eea24d6f5543e0564c8d38c8a
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://github.com/swig/swig/blob/v4.5.1/CHANGES.current

diff: https://github.com/swig/swig/compare/v4.4.1...v4.5.1
---
 pkgs/by-name/sw/swig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sw/swig/package.nix b/pkgs/by-name/sw/swig/package.nix
index 87935887a53e..2f957b862b93 100644
--- a/pkgs/by-name/sw/swig/package.nix
+++ b/pkgs/by-name/sw/swig/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "swig";
-  version = "4.4.1";
+  version = "4.5.1";
 
   src = fetchFromGitHub {
     owner = "swig";
     repo = "swig";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jsi83v9sg0n5kUfDACqdNAS2VuLSyxv+pe2LRcO4Khc=";
+    hash = "sha256-4E27t+ut0XGqiu0pEi8mo/rfDdT2Rb2jaiSu1xufZfU=";
   };
 
   # It is necessary to pull in the target pcre2-config binary this way because including pcre2 in nativeBuildInputs can create linking failures with cross-compilation
