From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] edac-utils: fix version, add __structuredAttrs
Date: Wed, 29 Jul 2026 22:34:33 +0000
Message-ID: <547233.patch.55bf2ba3bd5c@nixpkgs.nixlore.dev>
In-Reply-To: <547233@nixpkgs.nixlore.dev>
References: <547233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547233/commits/55bf2ba3bd5c48ec329f97d5a03d8660ea7eae10
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ed/edac-utils/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/ed/edac-utils/package.nix b/pkgs/by-name/ed/edac-utils/package.nix
index 3fd289e46c58..f0d690701391 100644
--- a/pkgs/by-name/ed/edac-utils/package.nix
+++ b/pkgs/by-name/ed/edac-utils/package.nix
@@ -10,7 +10,7 @@
 
 stdenv.mkDerivation {
   pname = "edac-utils";
-  version = "unstable-2023-01-30";
+  version = "0.18-unstable-2023-01-30";
 
   src = fetchFromGitHub {
     owner = "grondo";
@@ -36,6 +36,7 @@ stdenv.mkDerivation {
   # a Perl script. Perl from buildInputs is used by patchShebangsAuto in
   # fixupPhase to update the hash bang line.
   strictDeps = true;
+  __structuredAttrs = true;
   nativeBuildInputs = [ perl ];
   buildInputs = [
     perl
