From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.twscrape: 0.17.0 -> 0.18.1
Date: Wed, 27 May 2026 11:12:31 +0000
Message-ID: <524810.patch.dc1e4ce0b37f@nixpkgs.nixlore.dev>
In-Reply-To: <524810@nixpkgs.nixlore.dev>
References: <524810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524810/commits/dc1e4ce0b37f9822014aa0467e31a9ce710a8437
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/twscrape/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/twscrape/default.nix b/pkgs/development/python-modules/twscrape/default.nix
index a36b698555cc..a85ac5d68acd 100644
--- a/pkgs/development/python-modules/twscrape/default.nix
+++ b/pkgs/development/python-modules/twscrape/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "twscrape";
-  version = "0.17.0";
+  version = "0.18.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "vladkens";
     repo = "twscrape";
     tag = "v${version}";
-    hash = "sha256-0j6nE8V0CWTuIHMS+2p5Ncz7d+D6VagjtyfMbQuI8Eg=";
+    hash = "sha256-FQYBC/b2L+c6UtqMZcsuVom01n0sRpBvMTnE2zZh86U=";
   };
 
   build-system = [ hatchling ];
