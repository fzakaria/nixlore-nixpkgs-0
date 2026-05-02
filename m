From: "Cameron Brown" <me@cbrxyz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.yamllint: 1.37.1 -> 1.38.0
Date: Sat, 02 May 2026 21:47:36 +0000
Message-ID: <515973.patch.f49b857bf9ea@nixpkgs.nixlore.dev>
In-Reply-To: <515973@nixpkgs.nixlore.dev>
References: <515973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515973/commits/f49b857bf9eaaa56f9f6993e0df094ad7c88ee38
X-GitHub-Login: cbrxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/yamllint/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/yamllint/default.nix b/pkgs/development/python-modules/yamllint/default.nix
index 1f427196c9f8..b5a3c8f1ea19 100644
--- a/pkgs/development/python-modules/yamllint/default.nix
+++ b/pkgs/development/python-modules/yamllint/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "yamllint";
-  version = "1.37.1";
+  version = "1.38.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "adrienverge";
     repo = "yamllint";
     tag = "v${version}";
-    hash = "sha256-CohqiBoQcgvGVP0Bt6U768BY1aIwh59YRsgzJfaDmP0=";
+    hash = "sha256-4H8tbn2TRzTGIXmP9Hnmc93rGSLsWh5A5R9KAIz0mKM=";
   };
 
   build-system = [ setuptools ];
