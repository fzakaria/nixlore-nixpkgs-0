From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intel-compute-runtime: 26.18.38308.1 -> 26.18.38308.4
Date: Sat, 13 Jun 2026 15:29:20 +0000
Message-ID: <531398.patch.eaf18a7fde24@nixpkgs.nixlore.dev>
In-Reply-To: <531398@nixpkgs.nixlore.dev>
References: <531398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531398/commits/eaf18a7fde24a02367325227b19584e2a9e92e9f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intel-compute-runtime/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/intel-compute-runtime/package.nix b/pkgs/by-name/in/intel-compute-runtime/package.nix
index b03153c084db..73969a3b80e7 100644
--- a/pkgs/by-name/in/intel-compute-runtime/package.nix
+++ b/pkgs/by-name/in/intel-compute-runtime/package.nix
@@ -12,13 +12,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "intel-compute-runtime";
-  version = "26.18.38308.1";
+  version = "26.18.38308.4";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "compute-runtime";
     tag = finalAttrs.version;
-    hash = "sha256-539TqwzPhclEpyxrwRB0DBLCAgM8JojdshvhNp0jeKU=";
+    hash = "sha256-7Hig1oiZj+iZHMsE5nbWPFsALq1CPsF/roVl8fX7ojE=";
   };
 
   nativeBuildInputs = [
