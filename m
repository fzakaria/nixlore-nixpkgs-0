From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.exrex: 0.11.0 -> 0.12.0
Date: Tue, 18 Aug 2026 19:11:45 +0000
Message-ID: <554025.patch.e25c4ef42c99@nixpkgs.nixlore.dev>
In-Reply-To: <554025@nixpkgs.nixlore.dev>
References: <554025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554025/commits/e25c4ef42c99099e6add0ee1e3bbe5c5d5718f61
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/asciimoo/exrex/compare/239e4da37ff3a66d8b4b398d189299ae295594c3...239e4da37ff3a66d8b4b398d189299ae295594c3
---
 pkgs/development/python-modules/exrex/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/exrex/default.nix b/pkgs/development/python-modules/exrex/default.nix
index c293423d0519..db55b700bb13 100644
--- a/pkgs/development/python-modules/exrex/default.nix
+++ b/pkgs/development/python-modules/exrex/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "exrex";
-  version = "0.11.0";
+  version = "0.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
