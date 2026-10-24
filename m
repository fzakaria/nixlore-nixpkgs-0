From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.python-google-weather-api: 0.0.8 -> 0.0.9
Date: Sat, 24 Oct 2026 14:36:56 +0000
Message-ID: <578338.patch.42c21a683d73@nixpkgs.nixlore.dev>
In-Reply-To: <578338@nixpkgs.nixlore.dev>
References: <578338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578338/commits/42c21a683d7304289854986fa5a7c5b39f2151d9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/python-google-weather-api/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-google-weather-api/default.nix b/pkgs/development/python-modules/python-google-weather-api/default.nix
index 49d9f5ee95f5..863ca9249a6a 100644
--- a/pkgs/development/python-modules/python-google-weather-api/default.nix
+++ b/pkgs/development/python-modules/python-google-weather-api/default.nix
@@ -12,14 +12,14 @@
 
 buildPythonPackage rec {
   pname = "python-google-weather-api";
-  version = "0.0.8";
+  version = "0.0.9";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "tronikos";
     repo = "python-google-weather-api";
     tag = "v${version}";
-    hash = "sha256-1vTE1fOYi8/bAuDX4RRVEthjRW0ADZCh8skvcspU/I4=";
+    hash = "sha256-3svxsg4xt+/G7WZcFMQl3ROLGzCdppFOhuSxZFDCBMM=";
   };
 
   build-system = [ setuptools ];
