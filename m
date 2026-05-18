From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.7 -> 5.12.8
Date: Mon, 18 May 2026 05:03:48 +0000
Message-ID: <521439.patch.1d2c9a5af222@nixpkgs.nixlore.dev>
In-Reply-To: <521439@nixpkgs.nixlore.dev>
References: <521439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521439/commits/1d2c9a5af222ed82bf3c5bfe90d0086e004473a8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 241a0b3cbcd2f6c996365f043143f9968d43856d)
---
 pkgs/by-name/so/sope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 06f8c9fd1134..3ef83e1fe6ab 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,7 +14,7 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.7";
+  version = "5.12.8";
 
   src = fetchFromGitHub {
     owner = "Alinto";
