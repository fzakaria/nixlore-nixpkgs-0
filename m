From: "jon" <jon.garmilla.dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bulky: 4.4 -> 4.5
Date: Wed, 25 Nov 2026 09:00:56 +0000
Message-ID: <592940.patch.894c7fca2851@nixpkgs.nixlore.dev>
In-Reply-To: <592940@nixpkgs.nixlore.dev>
References: <592940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592940/commits/894c7fca28513b096dfd1ce7f459c5ff6c3aaf3f
X-GitHub-Login: jon-garmilla-dev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/linuxmint/bulky/compare/4.4...4.5
---
 pkgs/by-name/bu/bulky/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/bulky/package.nix b/pkgs/by-name/bu/bulky/package.nix
index 05e43b47dbb9..5c440f62b85f 100644
--- a/pkgs/by-name/bu/bulky/package.nix
+++ b/pkgs/by-name/bu/bulky/package.nix
@@ -15,13 +15,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "bulky";
-  version = "4.4";
+  version = "4.5";
 
   src = fetchFromGitHub {
     owner = "linuxmint";
     repo = "bulky";
     tag = finalAttrs.version;
-    hash = "sha256-fDoR2hmo/Yqi1hbPRXoGt2JhKyk/+2netMqivWyp81Y=";
+    hash = "sha256-/LdRCyktdBVP44V/Rk4FTFyd9jLmeqzVMYQW0Nb4hkM=";
   };
 
   nativeBuildInputs = [
