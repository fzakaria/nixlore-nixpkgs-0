From: "Jan Christoph Ebersbach" <jan-christoph.ebersbach@identinet.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sope: 5.12.8 -> 5.12.9
Date: Fri, 29 May 2026 16:18:33 +0000
Message-ID: <525639.patch.a5bea5ffc7e8@nixpkgs.nixlore.dev>
In-Reply-To: <525639@nixpkgs.nixlore.dev>
References: <525639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525639/commits/a5bea5ffc7e8005744dd218aade49f7b2f7fe8ca
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3c5295265ae2c0791ad40442dfe2dd240b95d276)
---
 pkgs/by-name/so/sope/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/sope/package.nix b/pkgs/by-name/so/sope/package.nix
index 3ef83e1fe6ab..8dc7f0414eba 100644
--- a/pkgs/by-name/so/sope/package.nix
+++ b/pkgs/by-name/so/sope/package.nix
@@ -14,7 +14,7 @@
 
 clangStdenv.mkDerivation rec {
   pname = "sope";
-  version = "5.12.8";
+  version = "5.12.9";
 
   src = fetchFromGitHub {
     owner = "Alinto";
