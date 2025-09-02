From: "Amaan Qureshi" <contact@amaanq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] binaryen: 123 -> 124
Date: Tue, 02 Sep 2025 22:44:40 +0000
Message-ID: <439735.patch.1540aa8fc29d@nixpkgs.nixlore.dev>
In-Reply-To: <439735@nixpkgs.nixlore.dev>
References: <439735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439735/commits/1540aa8fc29d3244dd74f75140c5bf1a0d144b36
X-GitHub-Login: amaanq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/binaryen/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/binaryen/default.nix b/pkgs/development/compilers/binaryen/default.nix
index 1943ce9e6b17..480cdf27e5bc 100644
--- a/pkgs/development/compilers/binaryen/default.nix
+++ b/pkgs/development/compilers/binaryen/default.nix
@@ -20,13 +20,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "binaryen";
-  version = "123";
+  version = "124";
 
   src = fetchFromGitHub {
     owner = "WebAssembly";
     repo = "binaryen";
     rev = "version_${version}";
-    hash = "sha256-SFruWOJVxO3Ll1HwjK3DYSPY2IprnDly7QjxrECTrzE=";
+    hash = "sha256-tkvO0gNESliRV6FOpXDQd7ZKujGe6q1mGX5V+twcE1o=";
   };
 
   nativeBuildInputs = [
