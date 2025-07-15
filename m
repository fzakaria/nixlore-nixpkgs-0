From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] python3Packages.nyt-games: 0.4.4 -> 0.5.0
Date: Tue, 15 Jul 2025 02:18:57 +0000
Message-ID: <425268.patch.62a0935d8259@nixpkgs.nixlore.dev>
In-Reply-To: <425268@nixpkgs.nixlore.dev>
References: <425268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425268/commits/62a0935d82595b725cb0d144f0edd31fef2cfbec
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/joostlek/python-nyt-games/releases/tag/v0.5.0
---
 pkgs/development/python-modules/nyt-games/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/nyt-games/default.nix b/pkgs/development/python-modules/nyt-games/default.nix
index bef5579488b6..4a434194de3c 100644
--- a/pkgs/development/python-modules/nyt-games/default.nix
+++ b/pkgs/development/python-modules/nyt-games/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "nyt-games";
-  version = "0.4.4";
+  version = "0.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "joostlek";
     repo = "python-nyt-games";
     tag = "v${version}";
-    hash = "sha256-eMJ96E4sGmekr6mOR30UIZBclH/0xc8AWv3zL1ItKjo=";
+    hash = "sha256-bpamhrTBDFp1c/RvvbVjRFXEn5HoxY+3jGH7NkfsFxo=";
   };
 
   build-system = [ poetry-core ];
