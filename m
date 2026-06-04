From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] noson: 5.6.25 -> 5.7.8
Date: Thu, 04 Jun 2026 22:33:42 +0000
Message-ID: <528154.patch.bf1a7f2bc291@nixpkgs.nixlore.dev>
In-Reply-To: <528154@nixpkgs.nixlore.dev>
References: <528154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528154/commits/bf1a7f2bc2913036c844490430267589bff29bea
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/no/noson/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/no/noson/package.nix b/pkgs/by-name/no/noson/package.nix
index 5c4b14d70cca..e420a6594f5d 100644
--- a/pkgs/by-name/no/noson/package.nix
+++ b/pkgs/by-name/no/noson/package.nix
@@ -11,13 +11,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "noson";
-  version = "5.6.25";
+  version = "5.7.8";
 
   src = fetchFromGitHub {
     owner = "janbar";
     repo = "noson-app";
     tag = finalAttrs.version;
-    hash = "sha256-Y+kyadcrGGpqxY7y1xkYh3BMDItE2LLwT6nJ2YuHp10=";
+    hash = "sha256-u/JTigABaUPn1YBNoj7/jl8pxrf/PmHxi3CTlPPGTLI=";
   };
 
   nativeBuildInputs = [
