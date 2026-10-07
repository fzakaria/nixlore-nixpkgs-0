From: "Clara Engler" <cve@cve.cx>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tor: 0.4.9.13 -> 0.4.9.14
Date: Wed, 07 Oct 2026 16:03:41 +0000
Message-ID: <571384.patch.e37c20a2ca36@nixpkgs.nixlore.dev>
In-Reply-To: <571384@nixpkgs.nixlore.dev>
References: <571384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571384/commits/e37c20a2ca3693d2d1f263f2e1cc78bf272ddeb8
X-GitHub-Login: cvengler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/to/tor/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/to/tor/package.nix b/pkgs/by-name/to/tor/package.nix
index 51cedffca3ec..f6197db6d0e8 100644
--- a/pkgs/by-name/to/tor/package.nix
+++ b/pkgs/by-name/to/tor/package.nix
@@ -46,11 +46,11 @@ in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tor";
-  version = "0.4.9.13";
+  version = "0.4.9.14";
 
   src = fetchurl {
     url = "https://dist.torproject.org/tor-${finalAttrs.version}.tar.gz";
-    hash = "sha256-XnSNMnLN9Ep9d0EXPzccje89lu7Ld+k8icUGY86cx5I=";
+    hash = "sha256-GCRJrByP9DJ42ie2mwIEDhHQPQMn222RJuQZDsYjXko=";
   };
 
   outputs = [
