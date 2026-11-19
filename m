From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libgig: 4.6.0 -> 4.6.1
Date: Thu, 19 Nov 2026 01:08:12 +0000
Message-ID: <590188.patch.7cf205dd7c50@nixpkgs.nixlore.dev>
In-Reply-To: <590188@nixpkgs.nixlore.dev>
References: <590188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590188/commits/7cf205dd7c509ce38de3e4e7464e916013a5d080
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libgig/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libgig/package.nix b/pkgs/by-name/li/libgig/package.nix
index e64fb641f145..5b15c4b927b7 100644
--- a/pkgs/by-name/li/libgig/package.nix
+++ b/pkgs/by-name/li/libgig/package.nix
@@ -12,11 +12,11 @@
 
 stdenv.mkDerivation rec {
   pname = "libgig";
-  version = "4.6.0";
+  version = "4.6.1";
 
   src = fetchurl {
     url = "https://download.linuxsampler.org/packages/${pname}-${version}.tar.bz2";
-    sha256 = "sha256-/DMSAiEJGeMXLE02qyQjHeo2Z9hyIUHwx5OcpUURnQE=";
+    sha256 = "sha256-lh4PqLMGRD1Bseu9LG5OnY+024UEUPgHhcTUWQ8S2Mo=";
   };
 
   nativeBuildInputs = [
