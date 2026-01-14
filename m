From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libspecbleach: 0.1.6 -> 0.2.0
Date: Wed, 14 Jan 2026 01:44:12 +0000
Message-ID: <479905.patch.bb1afc31db92@nixpkgs.nixlore.dev>
In-Reply-To: <479905@nixpkgs.nixlore.dev>
References: <479905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/479905/commits/bb1afc31db92a801f0c61257a94c4bc8bd43ce17
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libspecbleach/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libspecbleach/package.nix b/pkgs/by-name/li/libspecbleach/package.nix
index 1b0eca73d4a5..f3b3bb6d9042 100644
--- a/pkgs/by-name/li/libspecbleach/package.nix
+++ b/pkgs/by-name/li/libspecbleach/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation rec {
   pname = "libspecbleach";
-  version = "0.1.6";
+  version = "0.2.0";
 
   src = fetchFromGitHub {
     owner = "lucianodato";
     repo = "libspecbleach";
     rev = "v${version}";
-    sha256 = "sha256-Tw5nrGVAeoiMH00efJwcU+QLmKDZZTXHQPSV9x789TM=";
+    sha256 = "sha256-s8eHryJfLz63m08O7l3r2iXOAgFqiuVTEcD774C3iXE=";
   };
 
   nativeBuildInputs = [
