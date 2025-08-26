From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.5.24 -> 1.5.25
Date: Tue, 26 Aug 2025 05:30:06 +0000
Message-ID: <437017.patch.6d4c0772888c@nixpkgs.nixlore.dev>
In-Reply-To: <437017@nixpkgs.nixlore.dev>
References: <437017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437017/commits/6d4c0772888cca2c8be5e007729dd1a9be3afbaf
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CHanges: https://github.com/aws/s2n-tls/releases/tag/v1.5.25
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index 46208585ee39..e02330a9abf7 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.5.24";
+  version = "1.5.25";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     rev = "v${version}";
-    hash = "sha256-a5TJlxDj5B+fq8EUrlXtqGKtMC3S8PoIG2w12DTYVsc=";
+    hash = "sha256-Yk/57f/9LwrEi3/8chIAIiHsMIJwEQcWBbHROUTZx9M=";
   };
 
   nativeBuildInputs = [ cmake ];
