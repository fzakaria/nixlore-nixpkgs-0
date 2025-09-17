From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] s2n-tls: 1.5.25 -> 1.5.26
Date: Wed, 17 Sep 2025 20:39:43 +0000
Message-ID: <443862.patch.0b8d7caa83f7@nixpkgs.nixlore.dev>
In-Reply-To: <443862@nixpkgs.nixlore.dev>
References: <443862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/443862/commits/0b8d7caa83f7ad074c155f09b12c6f7b46fea673
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://github.com/aws/s2n-tls/releases/tag/v1.5.26
---
 pkgs/by-name/s2/s2n-tls/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/s2/s2n-tls/package.nix b/pkgs/by-name/s2/s2n-tls/package.nix
index e02330a9abf7..f4d0276b9f25 100644
--- a/pkgs/by-name/s2/s2n-tls/package.nix
+++ b/pkgs/by-name/s2/s2n-tls/package.nix
@@ -9,13 +9,13 @@
 
 stdenv.mkDerivation rec {
   pname = "s2n-tls";
-  version = "1.5.25";
+  version = "1.5.26";
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "s2n-tls";
     rev = "v${version}";
-    hash = "sha256-Yk/57f/9LwrEi3/8chIAIiHsMIJwEQcWBbHROUTZx9M=";
+    hash = "sha256-6Py1ygHinx3n7k/hQN+85C57YXh7ag0OGYR+NOnx1rE=";
   };
 
   nativeBuildInputs = [ cmake ];
