From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hitch: 1.8.0 -> 1.8.1
Date: Wed, 09 Dec 2026 13:02:06 +0000
Message-ID: <599819.patch.27bf5fd12433@nixpkgs.nixlore.dev>
In-Reply-To: <599819@nixpkgs.nixlore.dev>
References: <599819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599819/commits/27bf5fd12433dc067debd8ce53bad0dfa178982a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hi/hitch/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/hi/hitch/package.nix b/pkgs/by-name/hi/hitch/package.nix
index b56c183e1cea..f760b65f905d 100644
--- a/pkgs/by-name/hi/hitch/package.nix
+++ b/pkgs/by-name/hi/hitch/package.nix
@@ -9,12 +9,12 @@
   nixosTests,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  version = "1.8.0";
+  version = "1.8.1";
   pname = "hitch";
 
   src = fetchurl {
     url = "https://hitch-tls.org/source/hitch-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-38mUhLx//qJ6MWnoTWwheYjtpHsgirLlUk3Cpd0Vj04=";
+    sha256 = "sha256-1kMhL9cI2uI5EInlrSdBXrE03li17plnNIB44+ywEZY=";
   };
 
   nativeBuildInputs = [ pkg-config ];
