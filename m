From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libstemmer: 3.1.1 -> 3.2.1
Date: Mon, 09 Nov 2026 12:39:36 +0000
Message-ID: <585429.patch.14b492de4530@nixpkgs.nixlore.dev>
In-Reply-To: <585429@nixpkgs.nixlore.dev>
References: <585429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585429/commits/14b492de4530a7a0b02350a66fcef63a85870cf5
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libstemmer/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libstemmer/package.nix b/pkgs/by-name/li/libstemmer/package.nix
index c8f8a449efd2..395b12b726ea 100644
--- a/pkgs/by-name/li/libstemmer/package.nix
+++ b/pkgs/by-name/li/libstemmer/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libstemmer";
-  version = "3.1.1";
+  version = "3.2.1";
 
   src = fetchFromGitHub {
     owner = "snowballstem";
     repo = "snowball";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FpvV2brpjl0/l/EmrHN9tWFrXUUz9BDUH548MAjiTa8=";
+    hash = "sha256-duPM6N+wnglL41dp+ZkuAfAjcNPlTWbMZGQm3xHTIL4=";
   };
 
   nativeBuildInputs = [ perl ];
