From: "Ross Smyth" <18294397+RossSmyth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/42] memgraph: libz -> zlib
Date: Thu, 03 Dec 2026 15:31:47 +0000
Message-ID: <597089.patch.eea71b408eb4@nixpkgs.nixlore.dev>
In-Reply-To: <597089@nixpkgs.nixlore.dev>
References: <597089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597089/commits/eea71b408eb487c9835e5039aa8ba3fefbe1ca80
X-GitHub-Login: RossSmyth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
