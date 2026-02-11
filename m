From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.immutabledict: 4.2.2 -> 4.3.0
Date: Wed, 11 Feb 2026 00:10:29 +0000
Message-ID: <489255.patch.61cedf4de7d5@nixpkgs.nixlore.dev>
In-Reply-To: <489255@nixpkgs.nixlore.dev>
References: <489255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489255/commits/61cedf4de7d54242eed028c63b1bd8aa6473957d
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/corenting/immutabledict/blob/v4.3.0/CHANGELOG.md
---
 pkgs/development/python-modules/immutabledict/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/immutabledict/default.nix b/pkgs/development/python-modules/immutabledict/default.nix
index 35ab10d56044..4628776bfcd1 100644
--- a/pkgs/development/python-modules/immutabledict/default.nix
+++ b/pkgs/development/python-modules/immutabledict/default.nix
@@ -8,14 +8,14 @@
 
 buildPythonPackage rec {
   pname = "immutabledict";
-  version = "4.2.2";
+  version = "4.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "corenting";
     repo = "immutabledict";
     tag = "v${version}";
-    hash = "sha256-ymzOSPVe0Z82FAgVIagY9lyNiMiubXjSBnXIEwzwC20=";
+    hash = "sha256-Ap0Z0RCL+sjPTySa/At+SDRdCmSkooSekybugZdvUX0=";
   };
 
   build-system = [ poetry-core ];
