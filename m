From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chirp: 0.4.0-unstable-2025-08-31 -> 0.4.0-unstable-2025-09-11
Date: Sat, 13 Sep 2025 23:21:14 +0000
Message-ID: <442766.patch.cf8d84ac3f80@nixpkgs.nixlore.dev>
In-Reply-To: <442766@nixpkgs.nixlore.dev>
References: <442766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442766/commits/cf8d84ac3f80729f39dde62edb672021b3b8ef12
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ch/chirp/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ch/chirp/package.nix b/pkgs/by-name/ch/chirp/package.nix
index 509b98358904..e796218c860e 100644
--- a/pkgs/by-name/ch/chirp/package.nix
+++ b/pkgs/by-name/ch/chirp/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication {
   pname = "chirp";
-  version = "0.4.0-unstable-2025-08-31";
+  version = "0.4.0-unstable-2025-09-11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kk7ds";
     repo = "chirp";
-    rev = "906d7ec8b2e09f53710e1ef9616d58f8270841e2";
-    hash = "sha256-lsB8m9qn+pJp8tBekOo2DnQQrjF5P+NizdWaj0HaYPU=";
+    rev = "8d7cf0b140ee75ca1fa758df4b2ae23fe0dbfa3f";
+    hash = "sha256-62RYdnipNwgXwvmEzoyvsENueE3plOKFXAtsZEeg7Ok=";
   };
 
   nativeBuildInputs = [
