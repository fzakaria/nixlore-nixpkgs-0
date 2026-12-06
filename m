From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.discogs-client: 2.9 -> 2.10
Date: Sun, 06 Dec 2026 23:12:45 +0000
Message-ID: <598499.patch.f863eb385344@nixpkgs.nixlore.dev>
In-Reply-To: <598499@nixpkgs.nixlore.dev>
References: <598499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598499/commits/f863eb385344d9b9817a1ef620c7360992895a91
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/joalla/discogs_client/compare/v2.9...v2.10

Changelog: https://github.com/joalla/discogs_client/releases/tag/v2.10
---
 pkgs/development/python-modules/discogs-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/discogs-client/default.nix b/pkgs/development/python-modules/discogs-client/default.nix
index 8422690700a5..eb175773906a 100644
--- a/pkgs/development/python-modules/discogs-client/default.nix
+++ b/pkgs/development/python-modules/discogs-client/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "discogs-client";
-  version = "2.9";
+  version = "2.10";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "joalla";
     repo = "discogs_client";
     tag = "v${version}";
-    hash = "sha256-UWiop9hg6KSpSq4SnTtvFbRHYTnLe/Ed/o65sf78MYo=";
+    hash = "sha256-1Dx0KSYP15+izEfNSGfEw8lpjqSQPuhQkGntRA4srmo=";
   };
 
   propagatedBuildInputs = [
