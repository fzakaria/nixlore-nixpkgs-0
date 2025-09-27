From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nghttp3: 1.11.0 -> 1.12.0
Date: Sat, 27 Sep 2025 20:42:41 +0000
Message-ID: <446767.patch.41df7d1294ce@nixpkgs.nixlore.dev>
In-Reply-To: <446767@nixpkgs.nixlore.dev>
References: <446767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446767/commits/41df7d1294cea6d2e2f2f3161d9b6b68825043bd
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/ngtcp2/nghttp3/releases/tag/v1.12.0
---
 pkgs/by-name/ng/nghttp3/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ng/nghttp3/package.nix b/pkgs/by-name/ng/nghttp3/package.nix
index b1127feff371..5fd9b503d650 100644
--- a/pkgs/by-name/ng/nghttp3/package.nix
+++ b/pkgs/by-name/ng/nghttp3/package.nix
@@ -8,13 +8,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "nghttp3";
-  version = "1.11.0";
+  version = "1.12.0";
 
   src = fetchFromGitHub {
     owner = "ngtcp2";
     repo = "nghttp3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-8WQfXzzF3K0IJNectrE1amQ6Njq4pZslrcVun6Uhi6E=";
+    hash = "sha256-R8hIL2F99LteGTd779cnGJW2++stPgpbUEsglLEe1Fo=";
     fetchSubmodules = true;
   };
 
