From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] frozen-containers: 1.2.0-unstable-2026-09-23 -> 1.2.0-unstable-2026-10-09
Date: Sat, 10 Oct 2026 08:31:06 +0000
Message-ID: <572418.patch.002df532c160@nixpkgs.nixlore.dev>
In-Reply-To: <572418@nixpkgs.nixlore.dev>
References: <572418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572418/commits/002df532c1605163b2106f25e223d8336a32dfa6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fr/frozen-containers/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fr/frozen-containers/package.nix b/pkgs/by-name/fr/frozen-containers/package.nix
index aee50d2c449f..0936a837f158 100644
--- a/pkgs/by-name/fr/frozen-containers/package.nix
+++ b/pkgs/by-name/fr/frozen-containers/package.nix
@@ -7,13 +7,13 @@
 }:
 stdenv.mkDerivation {
   pname = "frozen-containers";
-  version = "1.2.0-unstable-2026-09-23";
+  version = "1.2.0-unstable-2026-10-09";
 
   src = fetchFromGitHub {
     owner = "serge-sans-paille";
     repo = "frozen";
-    rev = "1a6065fc39263b24e024317044d5833d690c474a";
-    hash = "sha256-H6kA+su5VHF3uvSG56Sj4LRWaOuvoA2e2XKuQKwly4Y=";
+    rev = "d53e0a11578d56dc331dc267c2084d52bcdee1d9";
+    hash = "sha256-j/K8KbQKkucM0JYmXSTXRk/PcdlADpDeLzkWfyHq1q0=";
   };
 
   nativeBuildInputs = [ cmake ];
