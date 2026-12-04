From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/42] memgraph: libz -> zlib
Date: Fri, 04 Dec 2026 01:08:36 +0000
Message-ID: <597288.patch.7858a83e7bb9@nixpkgs.nixlore.dev>
In-Reply-To: <597288@nixpkgs.nixlore.dev>
References: <597288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597288/commits/7858a83e7bb94102ab7f2a76442f3003a449c822
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit eea71b408eb487c9835e5039aa8ba3fefbe1ca80)
---
 pkgs/by-name/me/memgraph/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/me/memgraph/package.nix b/pkgs/by-name/me/memgraph/package.nix
index b52e9f49add4..22637480c1d4 100644
--- a/pkgs/by-name/me/memgraph/package.nix
+++ b/pkgs/by-name/me/memgraph/package.nix
@@ -5,7 +5,7 @@
   autoPatchelfHook,
   dpkg,
   libseccomp,
-  libz,
+  zlib,
   openssl,
   python313,
   nixosTests,
@@ -45,7 +45,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     (lib.getLib stdenv.cc.cc)
     libseccomp
-    libz
+    zlib
     openssl
     python313
   ];
