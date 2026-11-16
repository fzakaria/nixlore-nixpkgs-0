From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.solaredge-web: 0.5.0 -> 0.5.1
Date: Mon, 16 Nov 2026 05:28:54 +0000
Message-ID: <588903.patch.a0ca3ca2a18f@nixpkgs.nixlore.dev>
In-Reply-To: <588903@nixpkgs.nixlore.dev>
References: <588903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588903/commits/a0ca3ca2a18f7ecad8c9b20604ba099d3a2585d2
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/solaredge-web/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/solaredge-web/default.nix b/pkgs/development/python-modules/solaredge-web/default.nix
index 0a92dd0b4dc9..d796c4f9fb64 100644
--- a/pkgs/development/python-modules/solaredge-web/default.nix
+++ b/pkgs/development/python-modules/solaredge-web/default.nix
@@ -10,14 +10,14 @@
 
 buildPythonPackage rec {
   pname = "solaredge-web";
-  version = "0.5.0";
+  version = "0.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Solarlibs";
     repo = "solaredge-web";
     tag = "v${version}";
-    hash = "sha256-8XZN288QNJxXjIAGl6fD4wFaqWVxDw03GH56nfhTu2k=";
+    hash = "sha256-BPjBKoOUB6cKlh48NczIfAcFoRKioxoVkljfJUq42YI=";
   };
 
   build-system = [ setuptools ];
