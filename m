From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] artichoke: 0-unstable-2025-09-07 -> 0-unstable-2025-11-02
Date: Fri, 07 Nov 2025 07:19:56 +0000
Message-ID: <459389.patch.d61029794a14@nixpkgs.nixlore.dev>
In-Reply-To: <459389@nixpkgs.nixlore.dev>
References: <459389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459389/commits/d61029794a14b936f1cd81fb264fe5537281396c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/artichoke/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ar/artichoke/package.nix b/pkgs/by-name/ar/artichoke/package.nix
index d4d1c5e90c95..5ba757a6749c 100644
--- a/pkgs/by-name/ar/artichoke/package.nix
+++ b/pkgs/by-name/ar/artichoke/package.nix
@@ -10,16 +10,16 @@
 
 rustPlatform.buildRustPackage {
   pname = "artichoke";
-  version = "0-unstable-2025-09-07";
+  version = "0-unstable-2025-11-02";
 
   src = fetchFromGitHub {
     owner = "artichoke";
     repo = "artichoke";
-    rev = "8227e6dbb298631c67b4ca2cc4c911d0ef87f38a";
-    hash = "sha256-Pyffs4QB/SkayRwlMmIVagNiamznJp4Dt3nqRDJYfqU=";
+    rev = "dbeb76f881d1729a08a3e970cf57c205dcbfc03a";
+    hash = "sha256-XFNxc3vCS5BrzFtBBiD0bf/SOO/+nk9nY8NQJu2XynE=";
   };
 
-  cargoHash = "sha256-JD+qt0pu5wxIuLa3Bd9eadQFE7dyKzqxsAKPebG7+Zg=";
+  cargoHash = "sha256-Qz6vlh/LiB+07KRfSiLAgtW+Zg9KUj3XRQCPQxjUz3A=";
 
   nativeBuildInputs = [
     rustPlatform.bindgenHook
