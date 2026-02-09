From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] orthanc-plugin-dicomweb: remove misspelled SourceRoot
Date: Mon, 09 Feb 2026 00:51:46 +0000
Message-ID: <488533.patch.db58ef46337d@nixpkgs.nixlore.dev>
In-Reply-To: <488533@nixpkgs.nixlore.dev>
References: <488533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488533/commits/db58ef46337de101ea6354629dad6546d9604819
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The builders only uses 'sourceRoot'; 'SourceRoot' doesn't seem to be necessary.
---
 pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
index c34a5d44141f..65c09c277967 100644
--- a/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
+++ b/pkgs/by-name/or/orthanc-plugin-dicomweb/package.nix
@@ -59,8 +59,6 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail "cmake_minimum_required(VERSION 2.8)" "cmake_minimum_required(VERSION 3.10)"
   '';
 
-  SourceRoot = "${finalAttrs.src.name}/Build";
-
   nativeBuildInputs = [
     cmake
     python3
