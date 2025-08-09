From: =?utf-8?q?Oliv=C3=A9r_Falvai?= <ofalvai@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bpkg: re-enable darwin tests
Date: Sat, 09 Aug 2025 13:45:45 +0000
Message-ID: <432265.patch.9cf01873ef69@nixpkgs.nixlore.dev>
In-Reply-To: <432265@nixpkgs.nixlore.dev>
References: <432265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432265/commits/9cf01873ef6993720dddd9ae7c6d1bb6335302f1
X-GitHub-Login: ofalvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/build2/bpkg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/build2/bpkg.nix b/pkgs/development/tools/build-managers/build2/bpkg.nix
index 70ae1ca8d048..3aba98bac711 100644
--- a/pkgs/development/tools/build-managers/build2/bpkg.nix
+++ b/pkgs/development/tools/build-managers/build2/bpkg.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation rec {
     openssl
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin; # tests hang
+  doCheck = true;
 
   # Failing test
   postPatch = ''
