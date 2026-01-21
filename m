From: "Aaditya Watwe" <aaditya.watwe@nominal.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] grpc: update version to latest release 1.75.1 -> 1.76.0 required for latest version of Nominal packages
Date: Wed, 21 Jan 2026 19:03:36 +0000
Message-ID: <482387.patch.ddd08227715f@nixpkgs.nixlore.dev>
In-Reply-To: <482387@nixpkgs.nixlore.dev>
References: <482387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482387/commits/ddd08227715f714dcb0d36f1fb4cfcd25190c4e5
X-GitHub-Login: watwea-nominal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gr/grpc_cli/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/gr/grpc_cli/package.nix b/pkgs/by-name/gr/grpc_cli/package.nix
index 638ce231df31..46660512315c 100644
--- a/pkgs/by-name/gr/grpc_cli/package.nix
+++ b/pkgs/by-name/gr/grpc_cli/package.nix
@@ -11,7 +11,7 @@
 
 stdenv.mkDerivation rec {
   pname = "grpc_cli";
-  version = "1.75.1";
+  version = "1.76.0";
   src = fetchFromGitHub {
     owner = "grpc";
     repo = "grpc";
