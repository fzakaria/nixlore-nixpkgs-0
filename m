From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.spotifyaio: enable tests again
Date: Sat, 20 Dec 2025 20:37:09 +0000
Message-ID: <472810.patch.55ac9ff56c6b@nixpkgs.nixlore.dev>
In-Reply-To: <472810@nixpkgs.nixlore.dev>
References: <472810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472810/commits/55ac9ff56c6b4b454930a36bbb27d3f5b7645226
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/spotifyaio/default.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/python-modules/spotifyaio/default.nix b/pkgs/development/python-modules/spotifyaio/default.nix
index b20c7bcc550b..cae04ad83f90 100644
--- a/pkgs/development/python-modules/spotifyaio/default.nix
+++ b/pkgs/development/python-modules/spotifyaio/default.nix
@@ -41,9 +41,6 @@ buildPythonPackage rec {
     yarl
   ];
 
-  # With 0.6.0 the tests are properly mocked
-  doCheck = false;
-
   nativeCheckInputs = [
     aioresponses
     syrupy
