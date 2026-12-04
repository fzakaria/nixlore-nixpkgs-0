From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/42] smeagol: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:44 +0000
Message-ID: <597288.patch.c45754551239@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/c457545512391d750e0a9a20095f994c2d11001f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit b9cfea4710012b356a5b886d90749a9d0996765b)
---
 pkgs/by-name/sm/smeagol/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sm/smeagol/package.nix b/pkgs/by-name/sm/smeagol/package.nix
index 084eef11b8ea..f3016e117835 100644
--- a/pkgs/by-name/sm/smeagol/package.nix
+++ b/pkgs/by-name/sm/smeagol/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   pkg-config,
   libgit2,
-  libz,
+  zlib,
   zstd,
   versionCheckHook,
   nix-update-script,
@@ -30,7 +30,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   buildInputs = [
     libgit2
-    libz
+    zlib
     zstd
   ];
 
